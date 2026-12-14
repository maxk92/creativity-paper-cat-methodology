# Verification scripts (2026-12-08)

Read-only checks behind `../../docs/revision_2026-12-08/methodological_verification_results.md`
(moved here from the temporary folder `code-revision-08-12/verification/` on 2026-12-08, unchanged).
Scripts 04 to 06 were promoted into the pipeline with exports as `R/diagnostics/` (run by
`R/04_diagnostics.R`); the copies here are the originals as verified. They read the saved
models in `results/models/` and `results/data/ratings_wide.csv` and write nothing into
`results/`. Run from `data-analysis/creativity-ratings-psychometrics/` with

    OUT=<some folder> Rscript -e "source('<path>/05_parameter_draws.R')"

(`Rscript <file>` does not work: `R/jrt_functions.R` would take the script's folder as the
analysis root.) `outputs/` holds the small tables the report quotes.
