module
import all Lean.Environment
import Lean.CoreM
import Lean.Replay
import Lean.Util.FoldConsts

/-!
Audit the inventory from DeclAudit with the stock Lean kernel, from empty.
Selected terms can depend on private helpers of a later module. Close each
block under actual term dependencies before replaying it. The imported
library supplies input terms only. No imported theorem enters the replay
environment without a successful kernel check.
-/
open Lean

def say (s : String) : IO Unit := do
  let h ← IO.getStdout
  h.putStrLn s
  h.flush

def eqInfo (c x : ConstantInfo) : Bool :=
  c == x &&
  match c with
  | .ctorInfo _ | .recInfo _ | .inductInfo _ | .quotInfo _ => true
  | _ =>
    c.type.equal x.type &&
      match c.value? (allowOpaque := true), x.value? (allowOpaque := true) with
      | some a, some b => a.equal b
      | none, none => true
      | _, _ => false

/-- Keep one already checked theorem with exactly the same type and value
as an opaque dependency. No substitution of an axiom, proof stub or new name. -/
def sealed (t : TheoremVal) : ConstantInfo :=
  .opaqueInfo {toConstantVal := t.toConstantVal, value := t.value, all := t.all, isUnsafe := false}

def erasesNoProof (t : TheoremVal) (c : ConstantInfo) : Bool :=
  c.name == t.name && c.levelParams == t.levelParams && c.type.equal t.type &&
    match c.value? (allowOpaque := true) with
    | some v => v.equal t.value
    | _ => false

def checkedBatch (prior : Kernel.Environment) (batch : Std.HashMap Name ConstantInfo) :
    IO Kernel.Environment := do
  if batch.isEmpty then return prior
  let after ← prior.replay batch
  for (n, c) in batch do
    let some x := after.find? n | throw (IO.userError s!"kernel missing {n}")
    unless eqInfo c x do throw (IO.userError s!"kernel mismatch {n}")
  return after


/-- Proof terms of declarations accepted by the kernel. Preserve the original
theorem records so that visibility can be restored and checked at the end. -/
structure State where
  k : Kernel.Environment
  checkedProofs : Std.HashMap Name TheoremVal := {}

/-- Only already verified theorems can take part in the projection.
No definition, axiom, constructor, or term under test can enter through it. -/
def protect (s : State) (ns : Array Name) : IO State := do
  let mut cm := s.k.constants
  let mut kept := s.checkedProofs
  unless cm.map₁.isEmpty && !cm.stage₁ do throw (IO.userError "expected a replay from empty")
  for n in ns do
    let some (.thmInfo t) := cm.find? n | throw (IO.userError s!"unverified proof {n}")
    unless t.name == n && !kept.contains n do throw (IO.userError s!"duplicate proof {n}")
    let o := sealed t
    unless erasesNoProof t o do throw (IO.userError s!"cannot retain {n}")
    cm := cm.insert n o
    kept := kept.insert n t
  return ⟨{s.k with constants := cm},kept⟩

def restore (s : State) : IO Kernel.Environment := do
  let mut cm := s.k.constants
  for (n, t) in s.checkedProofs do
    let some (.opaqueInfo o) := cm.find? n | throw (IO.userError s!"missing stored body {n}")
    unless erasesNoProof t (.opaqueInfo o) do throw (IO.userError s!"changed stored body {n}")
    cm := cm.insert n (.thmInfo t)
  let result := {s.k with constants := cm}
  for (n, t) in s.checkedProofs do
    let some c := result.find? n | throw (IO.userError s!"lost proof {n}")
    unless eqInfo (.thmInfo t) c do throw (IO.userError s!"restoration failed {n}")
  say s!"Restored and compared {s.checkedProofs.size} original theorem records"
  return result

def uses (c : ConstantInfo) : NameSet := Id.run do
  let mut deps := c.getUsedConstantsAsSet
  if let .inductInfo i := c then
    for d in i.all do deps := deps.insert d
  if let .quotInfo _ := c then deps := deps.insert `Eq
  return deps

/-- Separate each theorem from its consumers, including indirect consumers
through definitions. Keep mutually recursive inductive groups together.
The built-in replay procedure resolves the remaining internal dependencies. -/
def replayGroup (s : State) (batch : Std.HashMap Name ConstantInfo)
    (out : IO.FS.Handle) : IO (State × Array ConstantInfo) := do
  let mut users : Std.HashMap Name (List Name) := {}
  for (n,c) in batch do
    if c.isUnsafe || c.isPartial then throw (IO.userError s!"invalid {n}")
    if c.isTheorem && (s.k.find? n).isSome then throw (IO.userError s!"repeated theorem {n}")
    for d in uses c do
      if batch.contains d then users := users.insert d (n :: users.getD d [])
  let mut pending := batch
  let mut state := s
  let mut recorded := #[]
  while !pending.isEmpty do
    let mut wait : List Name := []
    for (n,c) in pending do
      if c.isTheorem then wait := users.getD n [] ++ wait
    let mut blocked : Std.HashSet Name := {}
    while !wait.isEmpty do
      let n := wait.head!
      wait := wait.tail!
      if blocked.contains n || !pending.contains n then continue
      blocked := blocked.insert n
      wait := users.getD n [] ++ wait
    let mut ready : Std.HashMap Name ConstantInfo := {}
    let mut proofs := #[]
    for (n,c) in pending do
      unless blocked.contains n do
        ready := ready.insert n c
        if c.isTheorem then proofs := proofs.push n
    if ready.isEmpty then throw (IO.userError "cycle in theorem graph")
    for (n,c) in ready do
      for d in uses c do
        if pending.contains d && (!ready.contains d || pending[d]!.isTheorem) then
          throw (IO.userError s!"unresolved predecessor {n} <- {d}")
    let start ← IO.monoMsNow
    for (n,_) in ready do out.putStrLn s!"begin\t{n}"
    out.flush
    let k ← checkedBatch state.k ready
    for (n,_) in ready do
      let some c := k.find? n | throw (IO.userError s!"missing result {n}")
      recorded := recorded.push c
      pending := pending.erase n
      out.putStrLn s!"checked\t{n}"
    out.flush
    let elapsed := (← IO.monoMsNow) - start
    if elapsed >= 3000 then say s!"Kernel checked {ready.size} entries in {elapsed}ms"
    state ← protect {state with k} proofs
  unless batch.size == recorded.size do throw (IO.userError "incomplete batch")
  return (state,recorded)

/-- Write the actual outputs of each completed block to an optional directory.
These local receipts are never read by the verifier on a fresh run. -/
unsafe def saveProgress (cs : Array ConstantInfo) (checkpoint : String) (count : Nat) : IO Unit := do
  if checkpoint.isEmpty then return
  let name := Name.mkSimple s!"LLCProgress{count}"
  let path := System.FilePath.mk checkpoint / s!"{name}.olean"
  if ← path.pathExists then throw (IO.userError s!"refusing to overwrite {name}")
  let md : ModuleData :=
    { isModule := false, imports := #[], constNames := cs.map (·.name)
      constants := cs, extraConstNames := #[], entries := #[] }
  let tmp := path.addExtension "part"
  saveModuleData tmp name md
  IO.FS.rename tmp path

unsafe def controls : IO Unit := do
  let env ← importModules #[{module := `Init.Prelude}] {}
  let mut xs : Std.HashMap Name ConstantInfo := {}
  for n in [`True, `True.intro, `True.rec] do
    let some d := env.find? n | throw (IO.userError s!"no {n}")
    xs := xs.insert n d
  let e ← checkedBatch (← mkEmptyEnvironment).toKernelEnv xs
  let prev : TheoremVal := {name := `ReplayTest.checkedEarlier, levelParams := [], type := mkConst `True, value := mkConst `True.intro}
  let next : TheoremVal := {prev with name := `ReplayTest.next, all := [`ReplayTest.next], value := mkConst prev.name}
  let group := fun (t : TheoremVal) => (({} : Std.HashMap Name ConstantInfo).insert prev.name (.thmInfo prev)).insert t.name (.thmInfo t)
  let out ← IO.FS.Handle.mk "/dev/null" .write
  let (good,cs) ← replayGroup ⟨e,{}⟩ (group next) out
  let final ← restore good
  unless cs.size == 2 && final.find? next.name == some (.thmInfo next) &&
      final.find? prev.name == some (.thmInfo prev) do throw (IO.userError "changed result")
  for (reason,term) in [("wrong type",mkConst `True),("missing proof",mkConst `ReplayTest.doesNotExist)] do
    let err ← try
      discard <| replayGroup ⟨e,{}⟩ (group {next with value := term}) out
      pure ""
    catch ex => pure ex.toString
    unless err.contains "(kernel)" do throw (IO.userError s!"expected kernel rejection for {reason}: {err}")
    say s!"Rejected {reason} as expected: {err.take 180}"
  say "PASS control and both negative tests"

public unsafe def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  if args == ["--self-test"] then
    controls
    return
  let [file, modName, target] := args | throw (IO.userError "expected TSV, root module, declaration")
  let env ← importModules #[{module := modName.toName}] {}
  let mut remaining : Std.HashSet String := {}
  let inp ← IO.FS.Handle.mk file .read
  repeat
    let line ← inp.getLine
    if line.isEmpty then break
    let [m, _, n] := line.trimAsciiEnd.toString.splitOn "\t" | throw (IO.userError s!"invalid row {line}")
    let key := m ++ "\t" ++ n
    unless !remaining.contains key do throw (IO.userError s!"ambiguous name {key}")
    remaining := remaining.insert key
  let expected := remaining.size
  say s!"loaded {env.header.modules.size} modules, selecting {expected} declarations"
  let checked := (← mkEmptyEnvironment).toKernelEnv
  let cp := (← IO.getEnv "LLC_PROGRESS").getD ""
  if !cp.isEmpty then IO.FS.createDirAll cp
  let mut state : State := {k := checked}
  let outputPath := (← IO.getEnv "LLC_DECL_LOG").getD "/dev/null"
  let out ← IO.FS.Handle.mk outputPath .write
  let mut batch : Std.HashMap Name ConstantInfo := {}
  let mut seen : Std.HashSet Name := {}
  let mut total := seen.size
  let mut axioms : NameSet := {}
  for mi in env.header.modules, md in env.header.moduleData do
    let pr := mi.module.toString ++ "\t"
    let mut todo : List Name := []
    for n in md.constNames do
      if remaining.contains (pr ++ n.toString) then todo := n :: todo
    while !todo.isEmpty do
      let n := todo.head!
      todo := todo.tail!
      if seen.contains n then continue
      let some c := env.find? n | throw (IO.userError s!"missing declaration {n}")
      let some ix := env.getModuleIdxFor? n | throw (IO.userError s!"missing module for {n}")
      let m := env.header.modules[ix.toNat]!.module
      let key := m.toString ++ "\t" ++ n.toString
      unless remaining.contains key do throw (IO.userError s!"declaration outside manifest: {key}")
      seen := seen.insert n
      for d in c.getUsedConstantsAsSet do
        if !seen.contains d then todo := d :: todo
      if let .inductInfo i := c then
        for d in i.all do
          if !seen.contains d then todo := d :: todo
      if let .quotInfo _ := c then
        if !seen.contains `Eq then todo := `Eq :: todo
      if c.isUnsafe || c.isPartial then throw (IO.userError s!"unsafe or partial {n}")
      if let .axiomInfo _ := c then
        unless #[`propext, `Classical.choice, `Quot.sound].contains n do
          throw (IO.userError s!"unexpected axiom {n}")
        axioms := axioms.insert n
      batch := batch.insert n c
      remaining := remaining.erase key
    if batch.size >= 220 || (remaining.isEmpty && !batch.isEmpty) then
      say s!"begin {total+1}-{total+batch.size} through {mi.module}"
      let (next,results) ← replayGroup state batch out
      state := next
      saveProgress results cp (total+batch.size)
      total := total + batch.size
      say s!"checked {total} / {expected} through {mi.module}"
      batch := {}
  unless remaining.isEmpty && total == expected && seen.size == expected do
    throw (IO.userError s!"missing {remaining.size} declarations, example {remaining.toList.head?}")
  unless axioms.size == 3 do throw (IO.userError "wrong axiom count")
  let checked ← restore state
  let some thm := checked.find? target.toName | throw (IO.userError s!"no result for {target}")
  if target == "Langlands.Correspondence.FullCorrespondenceStatement" then
    unless (thm matches .defnInfo _) && thm.type.isProp do
      throw (IO.userError "expected the proposition")
  else
    unless target == "Langlands.Correspondence.fullCorrespondenceStatement" &&
        thm.isTheorem && thm.type.isConstOf `Langlands.Correspondence.FullCorrespondenceStatement do
      throw (IO.userError "wrong theorem")
  say s!"PASS: {target}, {total} declarations, axioms {axioms.toList}"
