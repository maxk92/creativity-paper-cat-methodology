# Rater calibration effects (burn-in robustness check)

Do the first ratings of a rater behave differently from later ones, and would the model
improve if each rater's first *k* ratings were left out?

Results and conclusions: `calibration_effects_summary.ipynb`.

## Run

```bash
bash run_calibration.sh        # about 3.5 h on 13 cores; CALIB_CORES sets the number of cores
```

The scripts reuse the paper's model code (`../creativity-ratings-psychometrics/R/jrt_functions.R`)
and read its cleaned data and fitted GRM. They write nothing outside this folder.

| Script | What it does |
|:--|:--|
| `R/00_order.R` | Position of every rating in its rater's sequence (by timestamp); flags tied timestamps |
| `R/01_position_effects.R` | Step 1: each rating against its leave-one-rater-out prediction under the paper's GRM, by position |
| `R/02_burnin_refits.R` | Step 2: refits without the first *k* ratings per rater, against 100 refits without *k* random ratings |
| `R/03_method_check.R` | Runs steps 1 and 2 on simulated data with and without a planted compression in the first 20 ratings |
| `R/04_session_effects.R` | Session starts: step 1 with the position within the rating session (new session after a gap of more than one hour; batch ratings removed), and refits without the first *k* ratings of every session |
| `R/05_shift_vs_compression.R` | Session starts: downward shift or compression? Residuals by thirds of predicted rating, and raw category shares |
| `R/calib_functions.R` | Shared functions and settings (grid of *k*, position bins) |

## Outputs

`results/*.csv` hold the aggregated results shown in the notebook. Files with the suffix
`_sim_null` and `_sim_planted` belong to the method check, files named `session_*` or with the
suffix `_session` to the session-level analysis. `results/data/` (rating-level
tables) and `results/models/` are not under version control.

Rater IDs are the pseudonyms of the main pipeline.

## Scope

Position counts over all ratings of a rater (scripts 01 to 03) or within rating sessions (04). The main pipeline,
its results and the manuscript are unchanged by this analysis.
