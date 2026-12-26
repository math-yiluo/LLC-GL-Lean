#!/usr/bin/env bash
# Execute from a fresh checkout with the pinned toolchain and Python >= 3.10.
set -euo pipefail
cd "$(dirname "$0")/.."
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-2}"
python3 scripts/verify.py
lake exe cache get
lake build LLCGLCheck
lake env lean LLCGLCheck.lean
for m in Langlands.Correspondence.FullCorrespondenceProof LLCGLFormulation LLCGLDirect LLCGLCheck; do
  lake env leanchecker -v "$m"
done
if [[ "${TRACE_TERMS:-0}" == 1 ]]; then
  bash scripts/trace.sh
fi
