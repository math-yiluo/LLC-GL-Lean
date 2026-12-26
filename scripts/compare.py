#!/usr/bin/env python3
"""Compare module and constant lists independently of traversal order."""
from pathlib import Path
import gzip
import sys

where = Path(sys.argv[1])
audit = Path(__file__).resolve().parents[1] / "audit"

def check(b, s):
    if not b:
        raise SystemExit(s)

def rows(path):
    with path.open("rb") as f:
        return {line.rstrip(b"\n") for line in f}

from_imports = rows(audit/"proof.txt")
external = {line.split(b"\t")[0] for line in rows(audit/"external.tsv")} - {b"module"}
loaded = rows(where/"trace.modules")
check(loaded == from_imports | external, "Loaded modules differ")
check(loaded == rows(audit/"loaded-modules.txt"), "Module inventory mismatch")
print("All", len(loaded), "imported modules accounted for")
hits = rows(where/"outside.tsv")
check(hits == rows(audit/"outside-proof.tsv") - {b"module\tmarker\tdeclaration"}, "Marker list changed")
excluded = {line.split(b"\t", 2)[2] for line in hits}
for kind in ["statement", "proof"]:
    with gzip.open(audit/(kind+"-declarations.tsv.gz"),"rb") as f:
        check(next(f).strip()==b"module\tkind\tdeclaration", "Incorrect header")
        expected = {line.rstrip(b"\n") for line in f}
    axioms = set()
    seen = 0
    with (where/("trace."+kind+".tsv")).open("rb") as f:
        for line in f:
            line = line.rstrip(b"\n")
            check(line in expected, "Unexpected or repeated declaration "+repr(line[:144]))
            expected.remove(line)
            module, tag, name = line.split(b"\t", 2)
            check(module in loaded, "Unknown module")
            if tag == b"axiom":
                axioms.add(name)
            check(name not in excluded, "A placeholder became reachable")
            seen += 1
    check(not expected, "Missing declarations")
    check(axioms == {b"Classical.choice", b"Quot.sound", b"propext"}, "Axiom mismatch")
    print(kind, seen, "exact matches, three standard axioms, no flagged declaration")
print("Direct marker declarations outside both closures:",len(hits))
