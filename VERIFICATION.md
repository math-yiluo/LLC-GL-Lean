# Verification record

Started on Gorilla on 26 December 2026 UTC in an isolated directory with Lean 4.35.0, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`. Analysis and tests used low CPU priority. The heavy jobs ran under dedicated systemd units with nice 19, CPU weight 1 and idle I/O scheduling. No task worker, production validation slot or public-library publication was used.

## What was checked

| Check | Observed result |
|---|---|
| Frozen inputs | [Provenance](audit/provenance.log) compares 102,451 selected original Git objects including paired notes, lock files and notices. The SHA-256 over the complete pinned Weil source package and its Lean options matches the lock. The selected 18,027 files match that package. |
| Import closure | [Lean parser](scripts/Scan.lean) starts at the two module roots and recursively parses imports. [Verification](audit/integrity.log) checks 120,457 selected Lean and Markdown files by SHA-256. The separate external source check covered the 11,408 loaded toolchain and package modules. |
| Statement build | [184 modules](audit/statement-build.log) compiled from their extracted sources in dependency order against the pinned external libraries. One [deprecation warning](audit/conductor-warning.log) concerns an old Mathlib import path. The original source is preserved. |
| Proof endpoints | [SupercuspidalCorrespondenceProof, FullCorrespondenceReduction and FullCorrespondenceProof](audit/endpoints.log) were compiled from extracted source. Other proof dependencies used copied build artifacts matched to source, with the freshly built statement modules installed into this isolated tree. This was an incremental check. A cold build of all 69,242 modules was not performed. |
| Lake and target checks | [Lake consumer and kernel logs](audit/lean-check.log) cover the correspondence, direct expanded target, inverse family and the formulation equivalence. Lean's `leanchecker` replayed the initial two audit modules and the root proof relative to their compiled imports. |
| Automorphic direction | [Additional run](audit/direct.log) checks [the direct characterization](LLCGLDirect.lean) and the updated consumer. Both modules were replayed with `leanchecker`. The comparison theorem and its application `LLCGLAudit.harrisTaylor` use exactly the three axioms below. |
| Independent constant traversal | [DeclAudit](scripts/DeclAudit.lean) walked referenced types and bodies, including opaque proofs, constructors and mutual inductive groups, without relying on the axiom cache. [Raw transcript](audit/constant-trace.log). |
| Statement kernel replay | The 56,075 reachable declarations of the statement passed [replay starting in an empty Lean kernel environment](audit/statement-replay.log). |
| Proof kernel replay | **Passed.** [Original run](audit/replay-prefix.log), [recovery](audit/recovery.log) and [completion](audit/full-replay.log). The kernel accepted `Langlands.Correspondence.fullCorrespondenceStatement` with its expected type on 29 December 2026 UTC. |
| Final coverage | [All 1,114,432 reachable entries](audit/coverage.json) are accounted for. The restored prefix and the 54,954 further checks are disjoint. All 919,228 theorem records were restored and compared, and [a new read of the 195 output files](audit/output-comparison.log) matched the journal and the imported declarations. |

The independent traversal, the replay and Lean’s axiom reports agree on the exact axiom set of the main theorem and statement. It is `propext`, `Classical.choice`, `Quot.sound`. The traversal found no `sorryAx`, no other axiom and no unsafe or partial constant in the reachable graph. These are checks of formal dependencies. The route from Lean definitions to the conventional mathematical reading is examined separately in [SEMANTICS.md](SEMANTICS.md).

The [replay investigation](REPLAY.md) explains how theorem opacity controlled the cost of definitional equality and how the checked prefix was recovered. This was a split kernel run with an audited state transfer. For a fresh run, [the verifier](scripts/ReplayClosure.lean) uses the proof terms as input and initializes a new empty kernel environment. It has no recovery interface.

## A replay ordering issue

The first full run stopped after 265,546 declarations. The kernel could not find a private simplification lemma used in `CategoryTheory.Abelian.instIsStableUnderCobaseChangeMonomorphisms`. Both [CommSq](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/CategoryTheory/Abelian/CommSq.lean#L43) and [Monomorphisms](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/CategoryTheory/Abelian/Monomorphisms.lean#L26) supply a theorem with that name. The module index of the public name points to the former, but Lean selected a proof that refers to the latter's private lemma. The inventory already included both names.

A [regression run](audit/replay-regression.log) imported just those two Mathlib modules and selected the 5,458 declarations reachable from the instance. For this diagnostic the batch boundary was forced immediately after `CommSq`, and the target check required a theorem under the instance's name. The original module ordering reproduced the missing constant. Recursively including all references of the selected proof before closing the batch passed the same test. The production replay still checks the named LLC theorem and its type. No upstream declaration, proof, source pin or allowed axiom was changed.

## Import versus constant dependencies

| Scope | Local source modules | Loaded modules including packages | Modules used by constants | Reachable declarations |
|---|---:|---:|---:|---:|
| Statement | 184 | 5,483 | 1,964 | 56,075 |
| Proof including statement | 69,242 | 80,650 | 64,934 | 1,114,432 |

The [mapping](audit/statement-index.md) lists the 184 statement modules. Of these, 133 contain a reached Langlands declaration. Importing the proof needs 51,215 original library modules and 18,027 vendored modules. The original library counts are Langlands 44,379, Nyll 1,088, StacksFrontier 5,543, StacksCore 48 and FontaineWintenberger 157. The module closure is intentionally broader than the mathematical proof term.

* [All loaded modules](audit/loaded-modules.txt) and [per-module external revisions](audit/external.tsv). The boundary of direct external imports is [listed separately](audit/external-imports.txt).
* [Statement declarations](audit/statement-declarations.tsv.gz) and [proof declarations](audit/proof-declarations.tsv.gz) are gzip-compressed UTF-8 TSV, with columns for module, kind and full declaration name. [Statement counts](audit/statement-usage.tsv) and [proof counts](audit/proof-usage.tsv) give the totals by module.
* The [marker scan](scripts/ScanPlaceholders.lean) examined compiled declarations in [837 candidate modules](audit/source-scan.txt) selected by source occurrences of `sorry`, `sorryAx`, `admit`, `axiom`, `native_decide` and native reduction names, including comments. For split Lean module artifacts it reads the most private part, since exported signatures alone may hide theorem bodies. It found [14 direct placeholders in 11 imported Weil files](audit/outside-proof.tsv). [Comparison](audit/comparison-of-inventories.log) checked every name against both traversals. All 14 are absent. The unconditional axiom test on the target is independent of this source screen.
* [check.sh](scripts/check.sh) gives the cold build path. [trace.sh](scripts/trace.sh) performs the independent checks on an existing build. Its `REPLAY_ALL=1` option uses the full declaration inventory. The tests require the source pins, not a connection to the original instance.

## Limits of the result

Only the import closure of the named theorem is included. An adjacent definition can name a different proposition without supplying its proof. Files beyond the closure, historical research notes and papers are not bundled. Replaying with Lean is a check by the same kernel implementation. It is not verification by an independently implemented kernel. No claim is made that every unrelated declaration in every imported file is complete.
