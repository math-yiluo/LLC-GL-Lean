import Lean.CoreM
import Lean.Replay
open Lean

/-!
Compare each saved kernel result with the declaration selected by a new import.
Run only on local replay output. No checkpoint is imported into the kernel.
Pass the path to the event log, the checkpoint directory, and the root module.
-/

def report (s : String) : IO Unit := do
  let h ← IO.getStdout
  h.putStrLn s
  h.flush

def sameResult (x y : ConstantInfo) : Bool :=
  x == y &&
    match x with
    | .recInfo _ | .inductInfo _ | .ctorInfo _ | .quotInfo _ => true
    | _ =>
       x.type.equal y.type &&
         match x.value? (allowOpaque := true), y.value? (allowOpaque := true) with
         | some a, some b => a.equal b
         | none, none => true
         | _, _ => false

unsafe def main (args : List String) : IO Unit := do
  let [journal, dir, root] := args | throw (IO.userError "journal directory module")
  initSearchPath (← findSysroot)
  let env ← importModules #[{module := root.toName}] {}
  let h ← IO.FS.Handle.mk journal .read
  let names := (← (System.FilePath.mk dir).readDir).filterMap fun f => do
    let s := f.fileName
    if !s.startsWith "LLCProgress" || !s.endsWith ".olean" then none
    else some ((s.drop 11 |>.dropEnd 6).toString.toNat!, f.path)
  let mut n := 0
  let mut last : Option Nat := none
  let mut seen : Std.HashSet Name := {}
  let mut finalName := Name.anonymous
  for (stop, file) in names.qsort (fun a b => a.1 < b.1) do
    let some (md,_) := (← readModuleDataParts #[file]).back? | throw (IO.userError "no data")
    unless md.imports.isEmpty && md.entries.isEmpty && md.extraConstNames.isEmpty &&
        !md.constants.isEmpty && md.constNames.size == md.constants.size do
      throw (IO.userError s!"bad receipt {file.fileName}")
    if let some prev := last then
      unless prev + md.constants.size == stop do throw (IO.userError "discontinuous receipt")
    else
      report s!"input count {stop-md.constants.size}"
    for name in md.constNames, c in md.constants do
      unless name == c.name && !seen.contains name && !c.isUnsafe && !c.isPartial do
        throw (IO.userError s!"invalid receipt {name}")
      seen := seen.insert name
      let some fromFile := env.find? name | throw (IO.userError s!"unknown result {name}")
      unless sameResult c fromFile do throw (IO.userError s!"payload drift {name}")
      let mut row ← h.getLine
      while row.startsWith "begin\t" do row ← h.getLine
      unless row == "checked\t" ++ name.toString ++ "\n" do
        throw (IO.userError s!"event mismatch {name}")
      n := n+1
      finalName := name
    last := some stop
  unless n > 0 && (← h.getLine).isEmpty do throw (IO.userError "trailing event or empty log")
  report s!"PASS {n} kernel records in {names.size} files, last count {last.getD 0}, last record {finalName}"
