import Lean.CoreM
import Lean.Replay

/-!
Replay the manifest of reachable declarations from a fresh import of the root.
The input is the raw TSV emitted by DeclAudit, without a header. Match names
inside the declaring module so that printed names with quoted components and
synthetic names need no parser. The kernel, starting empty, enforces dependency
availability. Every block ends at a module boundary.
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
  let mut total := 0
  let mut axioms : NameSet := {}
  for mi in env.header.modules, md in env.header.moduleData do
    let pr := mi.module.toString ++ "\t"
    for n in md.constNames do
      let key := pr ++ n.toString
      if !remaining.contains key then continue
      let some c := env.find? n | throw (IO.userError s!"missing declaration {n}")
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
  unless remaining.isEmpty && total == expected do
    throw (IO.userError s!"missing {remaining.size} declarations, example {remaining.toList.head?}")
  let some thm := checked.find? target.toName | throw (IO.userError s!"no result for {target}")
  unless thm.isTheorem && thm.type.isConstOf `Langlands.Correspondence.FullCorrespondenceStatement do
    throw (IO.userError "wrong target")
  say s!"PASS: {target}, {total} declarations, axioms {axioms.toList}"
