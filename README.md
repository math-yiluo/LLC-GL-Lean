# Local Langlands for GLₙ over p-adic fields

A source extraction of the statement and proof in [Langlands Library](https://github.com/math-yiluo/Langlands-lib), from the published library snapshot `f1cc4e4b43ad4ba5afe7a66bc4ed2867c5bb3733`. [Snapshot identity and dependency pins](audit/snapshot.json).

**Theorem.** For every prime $p$ and every finite extension $F/\mathbb Q_p$ there is a unique family of bijections, for all $n\ge 1$, from the Frobenius-semisimple complex Weil–Deligne classes of dimension $n$ to the irreducible admissible smooth complex representations of $\mathrm{GL}_n(F)$ up to isomorphism. It has the rank-one, determinant, twist, dual, and pair $L$ and $\varepsilon$ compatibilities. The comparison file gives the inverse direction used by Harris–Taylor.

| Start here | Purpose |
|---|---|
| [FullSpecification.lean](Langlands/Correspondence/FullSpecification.lean#L30) | Read the proposition and all outer quantifiers. |
| [FullCorrespondenceProof.lean](Langlands/Correspondence/FullCorrespondenceProof.lean#L21) | The closed proof, `Langlands.Correspondence.fullCorrespondenceStatement`. |
| [Supercuspidal proof](Langlands/Correspondence/SupercuspidalCorrespondenceProof.lean#L31) · [Extension and uniqueness](Langlands/Correspondence/FullCorrespondenceReduction.lean#L87) | Follow the two inputs to the final proof. |
| [Semantic audit](SEMANTICS.md) · [Statement index](audit/statement-index.md) | Compare the assertion with the original literature and trace the definitions. |
| [LLCGLDirect.lean](LLCGLDirect.lean) · [LLCGLFormulation.lean](LLCGLFormulation.lean) · [LLCGLCheck.lean](LLCGLCheck.lean) | Read the five conditions for automorphic inputs, the equivalence with the original formulation and its application to the proof. |
| [Verification record](VERIFICATION.md) | Check the exact scope of source builds, kernel replays, transitive axioms and upstream placeholders. |

**Kernel verification passed on 29 December 2026 UTC.** Lean accepted [the named theorem](audit/full-replay.log) after a split replay from an empty environment. The recovered 1,059,478 declarations and 54,954 further checks cover [all 1,114,432 reachable declarations](audit/coverage.json) exactly once. The only axioms are `propext`, `Classical.choice` and `Quot.sound`. The [replay notes](REPLAY.md) explain how the state was recovered and how theorem bodies were checked. Source compilation was incremental. The published verifier can rerun the entire check from empty without any recovery files.

## Contents

The source tree is cut at **module boundaries**. All 51,215 selected library modules retain their corresponding Markdown notes. The locked Weil package contributes another 18,027 Lean files under [external/weil-conjectures](external/weil-conjectures). Lean itself, Mathlib and Mathlib's packages are external dependencies with exact versions and a [per-module hash inventory](audit/external.tsv). Generated object files are excluded.

The [module graph](audit/module-graph.tsv) records each module, which part first needs it, the source path, SHA-256 and direct imports. The [proof closure](audit/proof.txt) includes the [statement closure](audit/statement.txt). The [declaration inventories](audit/usage.json) are finer. Some imported declarations play no role in the result. In particular, 14 upstream Weil declarations using `sorryAx` are **outside the theorem's transitive dependencies**. See [the exact list](audit/outside-proof.tsv).

## Reproduction

To check the archived inventory, run `python3 scripts/check_coverage.py`. It verifies the recorded sets, batch boundaries and final identities. A new kernel run uses the following procedure.

Use a Linux filesystem with long path support, the [pinned Lean toolchain](lean-toolchain), Git, Bash and Python 3.10 or newer. A cold build is large. The first command verifies source integrity and derives the import closure with Lean. The second builds the consumer from the locked project, prints its axioms and replays the four named modules. The last command rebuilds the declaration lists, compares them to the recorded results and runs the empty-environment replay.

```sh
python3 scripts/verify.py
LEAN_NUM_THREADS=2 bash scripts/check.sh
REPLAY_ALL=1 bash scripts/trace.sh
```

For a first look one can instead run `lake exe cache get` and `lake build LLCGLDirect`. This comparison uses just the 184 library modules of the proposition and two small audit modules. To read the proposition in isolation, build `Langlands.Correspondence.FullSpecification`. Do not use `lake update` to change the recorded versions.

## License

Original code, proofs and documentation in this repository are licensed under the [MIT + NO CLAUDE License (MITNC-1.0)](LICENSE) (`LicenseRef-MITNC-1.0`). Section 2 excludes Anthropic and the other parties defined there.

This grant covers only rights held by the licensor. Third-party material, including portions of files under `Langlands/`, remains subject to its original terms. See the [licenses and attribution notices](licenses/), the [Weil Conjectures license](external/weil-conjectures/LICENSE) and the [source note for material published without a license](licenses/RiemannHypothesis/SOURCE.md).
