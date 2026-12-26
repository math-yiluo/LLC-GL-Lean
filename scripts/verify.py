#!/usr/bin/env python3
"""Verify the frozen source manifest, Lean import graph and external package pins."""
from pathlib import Path
import csv
import hashlib
import json
import os
import subprocess
import sys

csv.field_size_limit(32 * 1024 * 1024)
ROOT = Path(__file__).resolve().parents[1]
A = ROOT / "audit"
TARGET = "Langlands.Correspondence.FullCorrespondenceProof"
STATEMENT = "Langlands.Correspondence.FullSpecification"

def require(condition, message):
    if not condition:
        raise SystemExit(message)

def lines(path):
    return path.read_text(encoding="utf-8").splitlines()

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def graph_check():
    with (A / "module-graph.tsv").open(encoding="utf-8") as handle:
        rows = {r["module"]: r for r in csv.DictReader(handle, delimiter="\t")}
    vend = ROOT / "external/weil-conjectures"
    srcs = {}
    for line in lines(A / "source.sha256"):
        digest, path = line.split("  ", 1)
        p = ROOT / path
        require(p.resolve().is_relative_to(ROOT) and not p.is_symlink(), f"Bad path {path}")
        require(sha(p) == digest, f"Hash mismatch {path}")
        srcs[path] = digest
    require(set(lines(A/"proof.txt")) == set(rows), "Incorrect proof inventory")
    require({p for p in srcs if p.endswith(".lean")} == {r["path"] for r in rows.values()}, "Lean inventory mismatch")
    for r in rows.values():
        require(srcs[r["path"]] == r["sha256"], f"Digest mismatch {r['module']}")
    for name, index in [(TARGET, "proof"), (STATEMENT, "statement")]:
        cmd = ["lean", "--run", "scripts/Scan.lean", ".", "external/weil-conjectures", name]
        result = subprocess.run(cmd, cwd=ROOT, capture_output=True, check=True, encoding="utf-8")
        included = set()
        external = set()
        for line in result.stdout.splitlines():
            kind, mod, *deps = line.split("\t")
            if kind == "E":
                external.add(mod)
                continue
            require(kind in {"V", "L"} and mod in rows, f"Unexpected module {mod}")
            path = Path(*mod.split(".")).with_suffix(".lean")
            path = (vend if kind == "V" else ROOT) / path
            require(path.relative_to(ROOT).as_posix() == rows[mod]["path"], f"Path mismatch {mod}")
            require(",".join(dict.fromkeys(deps)) == rows[mod]["imports"], f"Import mismatch {mod}")
            included.add(mod)
        require(included == set(lines(A / (index + ".txt"))), f"Incorrect {index} closure")
        if name == TARGET:
            require(external == set(lines(A/"external-imports.txt")), "External boundary mismatch")
        else:
            require(included == {m for m,r in rows.items() if r["part"] == "statement"}, "Statement label mismatch")
        print(f"{index}: {len(included)} source modules, {len(external)} direct external imports")
    print(f"Source integrity OK ({len(srcs)} files)")
    return set(rows)

def dep_check(local):
    lock = json.loads((ROOT/"lean-environment.lock.json").read_bytes())
    manifest = json.loads((ROOT/"lake-manifest.json").read_bytes())
    versions = {p["name"]:p["rev"] for p in manifest["packages"]}
    require(versions["mathlib"] == lock["mathlib_commit"], "Mathlib pin mismatch")
    versions["lean4"] = lock["lean_commit"]
    require(versions["lean4"] in subprocess.check_output(["lean","--version"],cwd=ROOT,text=True), "Lean commit mismatch")
    std = Path(subprocess.check_output(["lean","--print-prefix"],cwd=ROOT,text=True).strip())
    paths = {p: ROOT/".lake/packages"/p for p in versions}
    paths["lean4"] = std
    seen = set()
    with (A/"external.tsv").open(encoding="utf-8") as f:
        for r in csv.DictReader(f, delimiter="\t"):
            pkg = r["package"]
            require(versions[pkg] == r["revision"], f"Wrong pin for {pkg}")
            seen.add(r["module"])
            if "--external-sources" in sys.argv:
                p = paths[pkg] / r["source"]
                require(sha(p) == r["sha256"], f"External source mismatch {p}")
    require(set(lines(A/"external-imports.txt")) <= seen, "Unresolved external import")
    require(seen.isdisjoint(local), "Shadowed module")
    if (A/"loaded-modules.txt").exists():
        require(seen | local == set(lines(A/"loaded-modules.txt")), "Loaded module inventory mismatch")
    print(f"{len(seen)} external modules in the build, pins verified")

if __name__ == "__main__":
    dep_check(graph_check())
