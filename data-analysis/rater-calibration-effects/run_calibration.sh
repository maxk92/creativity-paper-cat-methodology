#!/usr/bin/env bash
# Runs the rater calibration (burn-in) analysis and executes the summary notebook.
# Needs the main pipeline's inputs: ratings_long_clean.csv, the raw export and
# results/models/grm.rds in ../creativity-ratings-psychometrics/.
#   CALIB_CORES=<n>   cores for the refits (default 10)
#   JRT_QUICK=1       small numbers of permutations/replicates for a quick check
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p results/logs
log="results/logs/run_$(date +%Y%m%d_%H%M%S).log"
{
  Rscript R/00_order.R
  Rscript R/01_position_effects.R
  Rscript R/02_burnin_refits.R
  Rscript R/03_method_check.R
  Rscript R/04_session_effects.R
  Rscript R/05_shift_vs_compression.R
  ../../.venv/bin/python -m nbconvert --to notebook --execute --inplace calibration_effects_summary.ipynb
} 2>&1 | tee "$log"
