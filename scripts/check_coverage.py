#!/usr/bin/env python3
"""Cross-check the archived run's coverage and identities without running Lean."""

from collections import Counter
from pathlib import Path
import gzip
import hashlib
import json
import re

AUDIT = Path(__file__).resolve().parents[1] / "audit"
ROOT = "Langlands.Correspondence.fullCorrespondenceStatement"
AXIOMS = {"Classical.choice", "Quot.sound", "propext"}


def check(ok, message):
    if not ok:
        raise SystemExit(message)


def main():
    data = json.loads((AUDIT / "coverage.json").read_bytes())
    inv = AUDIT / "proof-declarations.tsv.gz"
    check(hashlib.sha256(inv.read_bytes()).hexdigest() == data["proof_inventory_sha256"],
          "Unexpected declaration inventory")
    tail = gzip.decompress((AUDIT / "replay-tail.txt.gz").read_bytes())
    check(hashlib.sha256(tail).hexdigest() == data["continued_indices_sha256"],
          "Changed continuation order")
    order = [int(line) for line in tail.splitlines()]
    suffix = set(order)
    check(len(order) == len(suffix) == data["continued_count"], "Duplicate or missing row")
    positions = data["event_positions"]
    check(positions[ROOT] == len(order), "The last check was not the target")
    milestones = {order[k - 1]: name for name, k in positions.items()}
    markers = {line.split("\t")[2] for line in
               (AUDIT / "outside-proof.tsv").read_text(encoding="utf8").splitlines()[1:]}
    check(len(markers) == data["excluded_placeholders"], "Changed source screen")
    prefix = hashlib.sha256()
    counts = Counter()
    axs = set()
    seen = set()
    prior = 0
    with gzip.open(inv, "rt", encoding="utf8") as f:
        check(next(f).strip() == "module\tkind\tdeclaration", "Bad header")
        for i, row in enumerate(f, 1):
            module, kind, name = row.rstrip("\n").split("\t")
            check(name not in seen and name not in markers, "Duplicate or flagged declaration")
            seen.add(name)
            counts[kind] += 1
            if kind == "axiom":
                axs.add(name)
            if i in milestones:
                check(name == milestones.pop(i) and kind == "theorem", "Incorrect milestone")
            if i not in suffix:
                prefix.update(f"{i}\n".encode("ascii"))
                prior += 1
    check(not milestones and all(1 <= i <= len(seen) for i in suffix), "Row outside the manifest")
    check(prefix.hexdigest() == data["prefix_sorted_indices_sha256"],
          "The recovered set does not match the complement of the continuation")
    check(prior == data["prefix_count"] and prior + len(order) == len(seen) == data["total"],
          "Inconsistent totals")
    check(data["overlap"] == data["missing"] == 0 and counts == data["accepted_by_kind"],
          "Incorrect coverage accounting")
    check(axs == set(data["checked_axioms"]) == AXIOMS, "Unexpected axiom set")
    log = (AUDIT / "full-replay.log").read_text(encoding="utf8")
    begins = [(int(a), int(b), m) for a, b, m in
              re.findall(r"^begin (\d+)-(\d+) through (.+)$", log, re.M)]
    ends = [(int(b), int(n), m) for b, n, m in
            re.findall(r"^checked (\d+) / (\d+) through (.+)$", log, re.M)]
    check(len(begins) == len(ends) == data["rechecked_files"], "Incomplete batch log")
    last = prior
    for (a, b, m), (stop, ledger_size, mod) in zip(begins, ends):
        check(a == last + 1 and b >= a and (b, m) == (stop, mod)
              and ledger_size == len(seen), "Discontinuous batch")
        last = stop
    check(last == len(seen) and f"PASS: {ROOT}, {last} declarations," in log,
          "The kernel acceptance line is absent")
    check(f"Restored and compared {counts['theorem']} original theorem records" in log,
          "Restoration was not recorded")
    readback = (AUDIT / "output-comparison.log").read_text(encoding="utf8")
    check(f"PASS {len(order)} kernel records in {len(ends)} files, last count {last}, "
          f"last record {ROOT}" in readback, "Output comparison differs")
    print(f"PASS {prior} recovered + {len(order)} continued = {len(seen)}. "
          f"{len(ends)} batches. Axioms {sorted(axs)}.")


if __name__ == "__main__":
    main()
