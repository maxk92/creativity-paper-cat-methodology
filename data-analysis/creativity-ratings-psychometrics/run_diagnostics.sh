#!/usr/bin/env bash
# Diagnostic sensitivity analyses and the descriptive non-recognition summary, on the
# final saved models and the frozen rating matrix (~10 min; no primary model is refitted).
# run_pipeline.sh calls this after R/01 ... R/03 and before the display notebooks. For a
# targeted refresh of the manuscript views run it alone, then re-execute notebook 03:
#   bash run_diagnostics.sh
#   ../../.venv/bin/python -m nbconvert --to notebook --execute --inplace notebooks/03_jrt_supplement.ipynb
# JRT_RESULTS, JRT_QUICK and JRT_PYTHON as in run_pipeline.sh; JRT_DIAGNOSTICS=04,06 runs a subset.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
RES_DIR="${JRT_RESULTS:-results}"
PY="${JRT_PYTHON:-../../.venv/bin/python}"
mkdir -p "$RES_DIR/logs"
LOG="${JRT_LOG:-$RES_DIR/logs/diagnostics_$(date +%Y%m%d_%H%M%S).log}"
echo ">> diagnostics log: $LOG"
echo ">> R/04_diagnostics.R  ($(date +%H:%M:%S))" | tee -a "$LOG"
Rscript R/04_diagnostics.R >> "$LOG" 2>&1 || { echo "!! diagnostics failed - see $LOG"; tail -30 "$LOG"; exit 1; }
echo ">> notebooks/nonrecognition_summary.py  ($(date +%H:%M:%S))" | tee -a "$LOG"
"$PY" notebooks/nonrecognition_summary.py >> "$LOG" 2>&1 || { echo "!! non-recognition summary failed - see $LOG"; tail -30 "$LOG"; exit 1; }
echo ">> diagnostics done  ($(date +%H:%M:%S))" | tee -a "$LOG"
