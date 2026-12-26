import Lean.CoreM
import Lean.Replay
import Lean.Util.FoldConsts

/-!
Trace constants through their types and values. The traversal includes opaque
proofs, inductive constructors and mutual blocks. It bypasses the axiom cache.
Use the optional replay mode for the reachable constant set, as opposed to all
unrelated declarations in all the files that happen to be imported.
-/
open Lean

private def say (s : String) : IO Unit := do
  let h ← IO.getStdout
  h.putStrLn s
  h.flush

def related (c : ConstantInfo) : NameSet := Id.run do
  let mut s := c.getUsedConstantsAsSet
  if let .inductInfo i := c then
    for x in i.all do s := s.insert x
  if let .quotInfo _ := c then s := s.insert `Eq
  return s

def visit (env : Environment) (root : Name) (output : String) :
    IO (Std.HashMap Name ConstantInfo) := do
  let h ← IO.FS.Handle.mk output .write
  let mut pending := [root]
  let mut visited : Std.HashMap Name ConstantInfo := {}
  let mut axioms : NameSet := {}
  let mut modules : Std.HashSet Name := {}
  let mut bad : Nat := 0
  while !pending.isEmpty do
    let x := pending.head!
    pending := pending.tail!
    if visited.contains x then continue
    let some c := env.find? x | throw (IO.userError s!"No declaration for {x}")
    visited := visited.insert x c
    let some mid := env.getModuleIdxFor? x | throw (IO.userError s!"No module for {x}")
    let m := env.header.modules[mid.toNat]!.module
    modules := modules.insert m
    let kind := match c with
      | .axiomInfo _ => "axiom"
      | .defnInfo _ => "definition"
      | .thmInfo _ => "theorem"
      | .opaqueInfo _ => "opaque"
      | .ctorInfo _ => "constructor"
      | .inductInfo _ => "inductive"
      | .recInfo _ => "recursor"
      | .quotInfo _ => "quotient"
    if kind == "axiom" then axioms := axioms.insert x
    if c.isUnsafe || c.isPartial then
      say s!"UNSAFE OR PARTIAL {x}"
      bad := bad + 1
    h.putStrLn s!"{m}\t{kind}\t{x}"
    for dep in related c do
      if !visited.contains dep then pending := dep :: pending
    if visited.size % 100000 == 0 then say s!"traversed {visited.size}"
  h.flush
  say s!"{root}: {visited.size} declarations in {modules.size} modules, {bad} unsafe/partial, axioms {axioms.toList}"
  for ax in axioms do
    unless #[`propext, `Classical.choice, `Quot.sound].contains ax do
      throw (IO.userError s!"unexpected axiom {ax}")
  if bad != 0 then throw (IO.userError "unsafe or partial term dependency")
  return visited

unsafe def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  let modName := args.headD "Langlands.Correspondence.FullCorrespondenceProof"
  let root := (args[1]?.getD "Langlands.Correspondence.fullCorrespondenceStatement").toName
  let spec := (args[2]?.getD "Langlands.Correspondence.FullCorrespondenceStatement").toName
  let base := args[3]?.getD "trace"
  let env ← importModules #[{module := modName.toName}] {}
  let h ← IO.FS.Handle.mk (base ++ ".modules") .write
  for mi in env.header.modules do h.putStrLn mi.module.toString
  h.flush
  say s!"loaded {env.header.modules.size} modules"
  if args.contains "--statement-only" then
    let scs ← visit env spec (base ++ ".statement.tsv")
    let empty ← mkEmptyEnvironment
    let checked ← empty.toKernelEnv.replay scs
    unless (checked.find? spec).isSome do throw (IO.userError "missing statement after replay")
    say "Statement dependency replay accepted in an empty kernel environment"
    return
  let some ci := env.find? root | throw (IO.userError "missing theorem")
  unless ci.isTheorem && ci.type.isConstOf spec do
    throw (IO.userError s!"unexpected type of {root}")
  let _ ← visit env spec (base ++ ".statement.tsv")
  let cs ← visit env root (base ++ ".proof.tsv")
  if args.contains "--replay" then
    say "Starting replay of reachable declarations into an empty kernel environment"
    let fresh ← mkEmptyEnvironment
    let checked ← fresh.toKernelEnv.replay cs
    unless (checked.find? root).isSome do
      throw (IO.userError s!"replay did not install {root}")
    say "Kernel replay accepted the target"
