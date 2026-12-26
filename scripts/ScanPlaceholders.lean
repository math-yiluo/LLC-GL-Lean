import Lean.Environment
import Lean.Util.FoldConsts

open Lean

def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  let [file] := args | throw (IO.userError "expected list of modules")
  for s in (← IO.FS.lines file) do
    let p ← findOLean s.toName
    let mut parts := #[p]
    let server := OLeanLevel.server.adjustFileName p
    let priv := OLeanLevel.private.adjustFileName p
    if ← server.pathExists then
      parts := parts.push server
      if ← priv.pathExists then parts := parts.push priv
    -- The last (most private) part subsumes the public and server views.
    -- The public view can represent a theorem with a hidden proof as axiomInfo.
    let loaded ← readModuleDataParts parts
    let some (md, _) := loaded.back? | throw (IO.userError s!"missing {s}")
    for c in md.constants do
      if c.getUsedConstantsAsSet.contains `sorryAx then
        IO.println s!"{s}\tsorryAx\t{c.name}"
      if let .axiomInfo _ := c then
        IO.println s!"{s}\taxiom\t{c.name}"
