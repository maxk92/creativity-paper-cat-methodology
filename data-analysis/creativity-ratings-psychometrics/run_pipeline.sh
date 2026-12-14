#!/usr/bin/env bash
# Runs the JRT pipeline (R/01 ... R/03, ~12 min), the diagnostic sensitivity analyses
# (run_diagnostics.sh, ~10 min) and re-executes the two display notebooks. Run from the analysis folder:  bash run_pipeline.sh
# JRT_QUICK=1 bash run_pipeline.sh  gives a quick check (outputs not for the paper).
# Notebooks 00 and 01 are run separately (see README.md).
# JRT_RESULTS=<folder> writes to another results folder (validation runs);
# JRT_PYTHON=<python> sets the interpreter for the notebooks (default: the repo venv).
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
RES_DIR="${JRT_RESULTS:-results}"
PY="${JRT_PYTHON:-../../.venv/bin/python}"
mkdir -p "$RES_DIR/logs"
LOG="$RES_DIR/logs/run_$(date +%Y%m%d_%H%M%S).log"
echo ">> log: $LOG"
for s in 01_grm 02_comparison 03_simulations; do
  echo ">> R/$s.R  ($(date +%H:%M:%S))" | tee -a "$LOG"
  Rscript "R/$s.R" >> "$LOG" 2>&1 || { echo "!! $s failed - see $LOG"; tail -30 "$LOG"; exit 1; }
done
# diagnostic sensitivity analyses + non-recognition summary (shown in notebook 03)
JRT_LOG="$LOG" bash run_diagnostics.sh
echo ">> notebooks  ($(date +%H:%M:%S))" | tee -a "$LOG"
"$PY" -m nbconvert --to notebook --execute --inplace \
  notebooks/02_jrt_results.ipynb notebooks/03_jrt_supplement.ipynb >> "$LOG" 2>&1
echo ">> done  ($(date +%H:%M:%S))" | tee -a "$LOG"
