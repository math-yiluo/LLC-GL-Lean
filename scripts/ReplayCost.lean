module
import all Lean.Environment
import Lean.CoreM
import Lean.Util.FoldConsts

/-!
Reproduce the local cost comparison in a fresh process for each condition.
This independent diagnostic reads the original private theorem. It never
writes a module and never supplies any result to ReplayClosure.
-/
open Lean

private def modName := `WeilConjectures.AlgebraicGeometry.CondensedArtinSchreierTranslationAlgebra

private def shieldEqSymm (k : Kernel.Environment) : IO Kernel.Environment := do
  let some (.thmInfo t) := k.find? `Eq.symm | throw (IO.userError "no Eq.symm theorem")
  let o := ConstantInfo.opaqueInfo {
    toConstantVal := t.toConstantVal, value := t.value, all := t.all, isUnsafe := false }
  let c := k.constants
  unless c.map₁.contains t.name && t.name == `Eq.symm do throw (IO.userError "unexpected import")
  let result := { k with constants := {c with map₁ := c.map₁.insert t.name o} }
  let some (.opaqueInfo v) := result.find? `Eq.symm | throw (IO.userError "wrong visibility")
  unless v.type.equal t.type && v.value.equal t.value && v.levelParams == t.levelParams do
    throw (IO.userError "changed Eq.symm")
  return result

public unsafe def main (args : List String) : IO Unit := do
  let [mode] := args | throw (IO.userError "expected full, restricted or module")
  unless ["full","restricted","module"].contains mode do throw (IO.userError "bad mode")
  initSearchPath (← findSysroot)
  let file ← findOLean modName
  let parts ← readModuleDataParts #[file, OLeanLevel.server.adjustFileName file,
    OLeanLevel.private.adjustFileName file]
  let some (md,_) := parts.back? | throw (IO.userError "missing private data")
  let name := s!"_private.{modName}.0.AlgebraicGeometry.ProEtale.translation_eq"
  let some (.thmInfo t) := md.constants.find? (fun c => c.name.toString == name)
    | throw (IO.userError "missing translation_eq")
  let e ← importModules md.imports {} (level := if mode == "module" then .exported else .private)
  let k ← if mode == "restricted" then shieldEqSymm e.toKernelEnv else pure e.toKernelEnv
  if (k.find? t.name).isSome then throw (IO.userError "target already loaded")
  let budget := 35000000
  IO.println s!"{mode}, {e.header.modules.size} modules, type hash {hash t.type}, term hash {hash t.value}"
  let start ← IO.monoMsNow
  match k.addDeclCore budget 0 (.thmDecl t) none with
  | .ok after =>
    let some (.thmInfo v) := after.find? t.name | throw (IO.userError "missing result")
    unless v == t && v.value.equal t.value && v.type.equal t.type do throw (IO.userError "term drift")
    IO.println s!"accepted {t.name} with limit {budget} in {(← IO.monoMsNow) - start}ms"
  | .error .deterministicTimeout =>
    IO.println s!"timeout {t.name} with limit {budget} in {(← IO.monoMsNow) - start}ms"
    if mode != "full" then IO.Process.exit 2
  | .error ex => throw (IO.userError (← ex.toMessageData {} |>.toString))
