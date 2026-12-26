import Lean.Elab.ParseImportsFast
open Lean
def main (args : List String) : IO Unit := do
  let #[src, vend, root] := args.toArray | throw <| IO.userError "expected src vendor root"
  let mut seen : Std.HashSet String := {}
  let mut todo := [root]
  while !todo.isEmpty do
    let n := todo.head!
    todo := todo.tail!
    if seen.contains n then continue
    seen := seen.insert n
    let inWeil := n == "WeilConjectures" || n.startsWith "Weil." || n.startsWith "WeilConjectures."
    let dir := if inWeil then vend else src
    let path := dir ++ "/" ++ n.replace "." "/" ++ ".lean"
    if !(← System.FilePath.pathExists path) then
      IO.println ("E\t" ++ n)
      continue
    let h ← Lean.parseImports' (← IO.FS.readFile path) path
    let imps := h.imports.toList.map (·.module.toString)
    IO.println ((if inWeil then "V" else "L") ++ "\t" ++ n ++ "\t" ++ String.intercalate "\t" imps)
    todo := imps ++ todo
