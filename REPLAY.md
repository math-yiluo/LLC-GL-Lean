# Resuming the LLC kernel check

## Final result

**Passed.** On 29 December 2026 UTC, [the continuation](audit/full-replay.log) reached the original closed theorem `Langlands.Correspondence.fullCorrespondenceStatement` of type `Langlands.Correspondence.FullCorrespondenceStatement`. The checker restored and compared all 919,228 original theorem records. It reported the same three axioms as the independent dependency traversal. A separate process read [all 195 files](audit/output-comparison.log) from the continuation and matched all 54,954 records to the event log and another import of the frozen proof.

The [coverage record](audit/coverage.json) gives the counts, hashes and milestone positions. Among the checks after recovery, `translation_eq` was number 2,799 and `condensedArtinSchreierTranslation_algebra` was number 2,886. The last record, number 54,954, was the LLC theorem. The [row list](audit/replay-tail.txt.gz) contains the positions in the [declaration inventory](audit/proof-declarations.tsv.gz) in acceptance order, numbered from one after the header. The recorded prefix hash was calculated from the recovered set itself. The [offline check](scripts/check_coverage.py) reconstructs that set independently as the complement of the row list and checks its hash. It also checks every batch interval, the three milestones, the axiom list and the exclusion of all 14 upstream placeholder declarations.

## Why one theorem stalled

The first long run after correcting the [module ordering problem](VERIFICATION.md#a-replay-ordering-issue) reported [1,059,277 declarations](audit/replay-prefix.log). Its last module name was the end of the preceding group. The live Lean type checker was inside the proof of [the private theorem `AlgebraicGeometry.ProEtale.translation_eq`](external/weil-conjectures/WeilConjectures/AlgebraicGeometry/CondensedArtinSchreierTranslationAlgebra.lean#L56). The theorem identifies two presentations of a deck translation on the pushforward along the Artin–Schreier map. Its proof compares functorial identifications and transport across equalities.

The process reached a 95 GiB memory threshold. The corresponding source module compiled again, and [the new type and proof expression](audit/term-comparison.log) matched the existing ones by structural comparison. In isolation, the same theorem passed in the original module's import context. Loading every private implementation made a large difference.

Lean's [kernel constant representation](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/kernel/declaration.h#L433) lets [delta reduction](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/kernel/type_checker.cpp#L517) consult a theorem's proof when it is available. A full import exposes many such proofs. The [controlled comparison](audit/translation-cost.log) held the term, type and numerical kernel limit of 35,000,000 fixed. Each test used a fresh process.

| View | Imported modules | Result |
|---|---:|---|
| All private implementations | 6,190 | Deterministic timeout |
| Same imports with only the already proved `Eq.symm` treated as opaque | 6,190 | Accepted on both runs |
| Original exported module imports | 6,040 | Accepted |

This establishes one sufficient intervention. Other changes might have the same effect. The timing depends on CPU scheduling. The local contrast concerns the kernel's access to the proof of symmetry, with the same underlying equality operation. The single-theorem test [can be run independently](scripts/ReplayCost.lean). It provides no inputs to the full replay.

```sh
lake env lean -j1 -c .lake/Cost.c scripts/ReplayCost.lean
lake env leanc -O2 -o .lake/cost .lake/Cost.c
for mode in full restricted module restricted; do
  lake env .lake/cost "$mode"
done
```

A trial applying the restriction only during the check of `translation_eq` passed that declaration, then exhibited similar growth while checking [`condensedArtinSchreierTranslation_algebra`](external/weil-conjectures/WeilConjectures/AlgebraicGeometry/CondensedArtinSchreierTranslationAlgebra.lean#L82). That trial contributes no extra credit to the totals below.

## What the reusable verifier does

[ReplayClosure.lean](scripts/ReplayClosure.lean) starts with an empty kernel environment. The separate full import supplies candidate terms. The verifier checks the selected names and their dependencies against the manifest. It rejects unsafe and partial constants and fails on an axiom outside `propext`, `Classical.choice` and `Quot.sound`.

1. Close each batch over the selected terms. Split it so a theorem is verified before anything in the batch uses it, including through intervening definitions. Keep mutual inductive declarations together.
2. Call the pinned [Lean kernel replay routine](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Lean/Replay.lean#L59). The kernel checks the submitted type and value. Its replay routine also checks generated constructors and recursors. Compare the returned record with the input before logging success.
3. Only after a theorem passes, retain its kernel result and give later checks an opaque view of that proof. The name, universe parameters, type and proof body remain present. This restricts which reductions can be used in later checks. It introduces no extra axiom. Definitions retain their ordinary computational behavior.
4. Restore every original theorem record, compare it with the result captured at acceptance, check the exact inventory and axiom count, and test the final declaration against `Langlands.Correspondence.FullCorrespondenceStatement`. Any error fails the run.

The checker uses Lean's internal environment interface for the two views. It uses no modified kernel, unchecked declaration addition, placeholder term or skipped proof. The separate [control test](audit/statement-v2.log) also submits proofs of the wrong type and proofs using a missing constant. Both were rejected by the kernel. From empty, the new procedure accepted the statement closure, restored 41,702 theorem records and matched all 56,075 saved outputs to another import.

## What was carried over on Gorilla

The original process was frozen for read-only inspection. The preserved object was the checked kernel's persistent constant table, separate from the full input import and the unfinished type check. The recovery step serialized the reachable table objects and references to their original compiled files. The [recovery log](audit/recovery.log) records the comparison after reopening the same build in another process. All 93,213 referenced file regions were matched. Every recovered record was compared against the selected Lean input, including its type and any proof or definition value.

| Recovered records | Count |
|---|---:|
| Previously reported reachable declarations | 1,059,277 |
| Further reachable declarations already accepted inside the unfinished batch | 201 |
| Reachable declarations preserved | 1,059,478 |
| Additional kernel-generated records outside the requested inventory | 4,660 |
| Total in the frozen table | 1,064,138 |
| Reachable declarations still requiring replay | 54,954 |

The two problematic declarations and the final theorem were absent from the saved results. The continuation verified the recovered payloads again and took only the intersection with the manifest for coverage. The 4,660 extra entries were restricted to generated recursors and constructors. The earlier diagnostic trial's successful sub-batches were checked again by the general verifier.

The split run relies on the integrity of the frozen state and its one-time relocation. The [continuation source](audit/continuation.lean.txt) and [relocation source](audit/relocation.cpp.txt) document this boundary. They are archival text. The repository contains no live process image, machine-specific address table, compiler cache or deployment credential. For independent reproduction use the [clean path](README.md#reproduction). It has no recovery reader and takes no saved kernel state as input.

## Optional records for a clean run

The default proof run writes a declaration journal in `.lake/audit/kernel-progress.tsv`. To retain serialized records, set `LLC_PROGRESS` to a fresh directory with space for the proof terms. The script then also runs [CheckKernelOutput.lean](scripts/CheckKernelOutput.lean) against another import. This compares the outputs and journal independently of the replay loop. Only use locally generated data with the matching Lean toolchain.

```sh
LLC_PROGRESS="$PWD/.lake/audit/records" REPLAY_ALL=1 bash scripts/trace.sh
```
