import Lean.CoreM
import Lean.Replay
import Lean.Util.FoldConsts

/-!
Replay the manifest of reachable declarations from a fresh import of the root.
The input is the raw TSV emitted by DeclAudit, without a header. Match names
by the module index and declaration name used by DeclAudit. Imported modules
can supply distinct proofs of the same theorem. Lean's selected proof can use
private helpers from a later module. Close each block under the dependencies
of the selected terms before handing it to the initially empty Lean kernel.
-/
open Lean

def say (s : String) : IO Unit := do
  let h ← IO.getStdout
  h.putStrLn s
  h.flush

unsafe def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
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
  let mut checked := (← mkEmptyEnvironment).toKernelEnv
  let mut batch : Std.HashMap Name ConstantInfo := {}
  let mut seen : Std.HashSet Name := {}
  let mut total := 0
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
    if batch.size >= 8000 || (remaining.isEmpty && !batch.isEmpty) then
      checked ← checked.replay batch
      total := total + batch.size
      say s!"checked {total} / {expected} through {mi.module}"
      batch := {}
  unless remaining.isEmpty && total == expected && seen.size == expected do
    throw (IO.userError s!"missing {remaining.size} declarations, example {remaining.toList.head?}")
  let some thm := checked.find? target.toName | throw (IO.userError s!"no result for {target}")
  unless thm.isTheorem && thm.type.isConstOf `Langlands.Correspondence.FullCorrespondenceStatement do
    throw (IO.userError "wrong target")
  say s!"PASS: {target}, {total} declarations, axioms {axioms.toList}"
