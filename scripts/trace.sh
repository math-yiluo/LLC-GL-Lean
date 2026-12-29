#!/usr/bin/env bash
# Run after a successful build of LLCGLCheck. Requires a native Lean distribution.
set -euo pipefail
cd "$(dirname "$0")/.."
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-1}"
d=.lake/audit
mkdir -p "$d"
mod=Langlands.Correspondence.FullCorrespondenceProof
thm=Langlands.Correspondence.fullCorrespondenceStatement
spec=Langlands.Correspondence.FullCorrespondenceStatement
lake env lean -j1 -c "$d/DeclAudit.c" scripts/DeclAudit.lean
lake env leanc -O2 -o "$d/DeclAudit" "$d/DeclAudit.c"
lake env "$d/DeclAudit" Langlands.Correspondence.FullSpecification "$thm" "$spec" "$d/statement" --statement-only
lake env "$d/DeclAudit" "$mod" "$thm" "$spec" "$d/trace"
lake env lean --run scripts/ScanPlaceholders.lean audit/source-scan.txt > "$d/outside.tsv"
python3 scripts/compare.py "$d"
if [[ "${REPLAY_ALL:-0}" == 1 ]]; then
  lake env lean -j1 -c "$d/ReplayClosure.c" scripts/ReplayClosure.lean
  lake env leanc -O2 -o "$d/ReplayClosure" "$d/ReplayClosure.c"
  lake env "$d/ReplayClosure" --self-test
  export LLC_DECL_LOG="${LLC_DECL_LOG:-$d/kernel-progress.tsv}"
  lake env "$d/ReplayClosure" "$d/trace.proof.tsv" "$mod" "$thm"
  if [[ -n "${LLC_PROGRESS:-}" ]]; then
    lake env lean -j1 -c "$d/CheckKernelOutput.c" scripts/CheckKernelOutput.lean
    lake env leanc -O2 -o "$d/CheckKernelOutput" "$d/CheckKernelOutput.c"
    lake env "$d/CheckKernelOutput" "$LLC_DECL_LOG" "$LLC_PROGRESS" "$mod"
  fi
fi
