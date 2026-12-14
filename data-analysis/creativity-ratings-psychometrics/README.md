# Psychometric analysis of incompletely crossed creativity ratings

Creativity ratings (CAT-style, unipolar 7-point scale) of football actions. Raters
were assigned to actions in an unbalanced, incompletely crossed design, so each
action has a different number of ratings from a different subset of raters.

The central model is **judge response theory (JRT) as a graded response model
(GRM)**: raters are the items, actions (products) are the persons, and the model is
fitted by marginal maximum likelihood in `mirt`. Its scores, information and
reliability are what the paper uses. An adjacent-category ladder (rating scale
model / MFRM → partial credit model → generalized partial credit model) and two
naive indices (Cronbach's α, Krippendorff's α) are computed for comparison only.
`../../reference/jrt_reference.json` states what a JRT analysis should report and
how to word it; [`AUDIT.md`](AUDIT.md) is the history of the October 2026 audit
from which this pipeline was condensed (2026-11-10).

**What is where (state of 2026-12-08).**

- Current revision: the reporting plan of 2026-12-08, `docs/revision_2026-12-08/analysis_specification.md`
  (what goes to the main paper, to the supplement, or is no longer reported), with the evidence
  behind it in `docs/revision_2026-12-08/methodological_verification_results.md` and the read-only
  check scripts in `tests/verification_2026-12-08/`. Both documents name working files of that
  day (`implementation_report.md`, `manuscript_update_report.md`, `ANALYSIS_TODO.md`, `jrt.zip`)
  that were removed afterwards; what they decided is implemented here.
- Nothing analytical was deleted in that revision: analyses that are no longer reported are still
  computed and saved, and their displays sit in the "Legacy" sections of notebooks 02 and 03.
- `AUDIT.md` is the history of the October 2026 audit (why 15 ratings, why `sirt` for M1, …). It
  describes earlier data and mentions files that no longer exist.
- Open work is not tracked here but in the manuscript: the `FILL IN (FI-…)` markers in
  `manuscript/manuscript.qmd`, the literature check `manuscript/introduction_literature_verification.md`
  (with `manuscript/07_rater_number_evidence.md`) and the unapplied
  `manuscript/instructions_definition_justification.md`. Still to do for the analysis: archive
  code and data with a DOI for the availability statement (FI-15) and record the commit (FI-6).
- Side analyses: `../rater-calibration-effects/`, `../rater-demographics/`.

## Pipeline

| Step | File | Runs | What it does |
|---|---|---|---|
| 0 | `notebooks/00_data_loading_preprocessing.ipynb` | local | Reads the ratings from the local sheet download `data/raw/creativity-data.xlsx` (see Running), joins StatsBomb event details (required), unifies accounts of the same person, pseudonymises raters (`R01`…), removes all rows for event types outside the analysis (`EXCLUDED_EVENT_TYPES` in `notebooks/analysis_scope.py`; first cleaning step), drops "action not recognised" ratings, resolves duplicates (latest timestamp kept). Writes `data/processed/ratings_long_clean.csv` and `results/tables/` |
| 1 | `R/01_grm.R` | local, ~3 min | Data basis (rater exclusion, wide matrix, category use, connectivity, descriptives), GRM fit, rater parameters with SEs, EAP scores with posterior SDs, rater and panel information, reliability (empirical, model-based, per product), raw mean vs GRM score, figures; then the supplementary diagnostics: conditional 95% intervals from parameter draws (with counts of why draws are rejected), infit/outfit and S-X², Q3, C2 |
| 2 | `notebooks/01_data_overview.ipynb` | local | Descriptive design overview for the manuscript (degree distributions, response styles, rating distribution). Reads `results/data/excluded_raters.csv`, so it needs step 1 |
| 3 | `R/02_comparison.R` | local, ~5 min | M1 RSM/MFRM (`sirt::rm.facets`), M2 PCM and M3 GPCM (`mirt`), information criteria, comparisons within the ladder, the common ordering comparison of raw mean, M1, M2 and M3 with the GRM score (`score_ordering_common.csv`), legacy score agreement, rater parameters by model, M1 rater fit, per-model marginal reliability; GRM refitted on all raters (sensitivity); Cronbach's α and Krippendorff's α with bootstrap CIs; the reliability overview table |
| 4 | `R/03_simulations.R` | local, ~3 min | Reliability by number of ratings, simulated from the fitted GRM: k = 1…10 random raters per product, and the actual design topped up to at least 4 ratings per product |
| 4a | `R/04_diagnostics.R` + `notebooks/nonrecognition_summary.py` (`bash run_diagnostics.sh`) | local, ~10 min | Diagnostic sensitivity analyses on the saved GRM and the frozen rating matrix (no primary model is refitted): the four models on the 28 raters who used all categories (`R/diagnostics/04_common_support_sensitivity.R`), transformed-parameter draws against a replay of the accepted draws (`05_transformed_draw_sensitivity.R`), fit diagnostics under the fitted GRM on the realised design (`06_fit_model_reference.R`); and the descriptive count of "action not recognised" flags in the raw export by event type, match, action and retained rater. Writes `results/supplement/` and `results/logs/diagnostic_manifest.csv` |
| 5 | `notebooks/02_jrt_results.ipynb` | local, seconds | Display notebook with the **main-paper** tables and figures, by research question (10 labelled objects), 3 supplementary objects that keep their identifier here, and 2 legacy displays |
| 6 | `notebooks/03_jrt_supplement.ipynb` | local, seconds | Display notebook with the **supplementary** tables and figures (41 labelled objects, four of them from step 4a) and 4 legacy displays |
| 7 | `notebooks/05_rating_profile_comparison.ipynb` | local, seconds | Rating profile before vs after a data update (ratings, products, raters, products with 1, 2, 3, … ratings), on the cleaned data and the analysis sample; `BEFORE_CSV` names the earlier freeze. Writes `results/tables/rating_profile_comparison.{csv,png}`. Needs step 1 |
| 8 | `notebooks/06_action_sample_provenance.ipynb` | local, seconds | Where the rated actions come from: assigns every product of the analysis sample to the layer in which it entered the stimulus pool (by date of first rating) and to the saved sample files of the rating study (`../../../00-data/`, read-only), and reports the achieved distribution by event type, pitch zone, competition and edition. Writes `results/tables/action_sample_provenance_*.csv`. Needs steps 0 and 1 |

`R/jrt_functions.R` holds the shared settings (paths, seed `20260713`, mirt
settings, the I/(I+1) reliability helpers). `notebooks/jrt_display.py` holds the
table and figure formatting used by notebooks 02 and 03. The R scripts write CSVs
and figures; the notebooks only display them (a few figures are drawn in the
notebook from the CSVs). `mirt` is used directly rather than through the `jrt`
package, because the pipeline needs the mirt object itself (information,
simulation, parameter draws, fixed-parameter refits).

## Running

**Raw data.** The ratings live in the rating app's Google Sheet (ID
`1KUcLAxm5g-zz9myrTcQOLH5L09JmFCRaIJ0woCzY1TA`, tabs `ratings`, `users`, `rating_log`). The
sheet holds personal data and is access-restricted, so nothing in the pipeline downloads it.
Download it by hand (File → Download → Microsoft Excel (.xlsx)) and save it as
`data/raw/creativity-data.xlsx` (gitignored). Notebook 00 reads its first worksheet (`ratings`),
and `../rater-demographics/` reads its `users` worksheet. A fresh download is a data update:
everything after notebook 00 changes once 00 is re-run on it.

```bash
cd notebooks && ../../../.venv/bin/python -m nbconvert --to notebook --execute --inplace 00_data_loading_preprocessing.ipynb && cd ..
bash run_pipeline.sh            # R/01 ... R/03, diagnostics (step 4a), then notebooks 02 and 03 (~22 min, log in results/logs/)
cd notebooks && ../../../.venv/bin/python -m nbconvert --to notebook --execute --inplace 01_data_overview.ipynb
```

- `bash run_diagnostics.sh` runs step 4a alone on the saved models, for a targeted refresh of
  the four diagnostic tables without re-estimating the primary models; re-execute notebook 03
  afterwards (`../../.venv/bin/python -m nbconvert --to notebook --execute --inplace notebooks/03_jrt_supplement.ipynb`).
  `JRT_DIAGNOSTICS=04,06` runs a subset of the R diagnostics. Each diagnostic adds its row to
  `results/logs/diagnostic_manifest.csv` (hashes of the input, the rating matrix, the saved GRM and
  the script, seed, draws/replications, code version, packages). Notebook 03 stops if that manifest
  does not match `run_manifest.csv`, comes from a quick run, or has other replication counts
  (`check_diagnostics()` in `jrt_display.py`). A `JRT_QUICK` diagnostic run refuses to write into a
  results folder that holds full diagnostics; use `JRT_RESULTS` for tests.
- `JRT_QUICK=1 bash run_pipeline.sh` lowers the draws, imputations, bootstraps and
  replications for a quick check; those outputs are not for the paper.
- `JRT_SKIP_KRIPP_BOOT=1` skips the Krippendorff bootstrap; the alpha itself is still
  computed, its CI stays empty. Unset, empty or `0` runs it (until 2026-12-08 any non-empty
  value, also `0`, skipped it). There is no longer a reason to skip it: the replications
  now use an exact count-based implementation (`kripp_alpha_ordinal()` in
  `R/jrt_functions.R`, checked against `irr` in every run) and take seconds instead of
  about an hour with 40 raters.
- `JRT_RESULTS=<folder>` makes the R scripts and the display notebooks write and read
  another results folder, e.g. for a validation run that must not overwrite `results/`.
- `JRT_PYTHON=<python>` sets the interpreter for the notebooks in `run_pipeline.sh`
  (default: the repo venv).
- Every R script adds its row to `results/logs/run_manifest.csv` (time, SHA-256 of the
  input, code version, flags, package versions). The display notebooks stop if the three
  scripts did not run on the same input, if the run was a quick run, or if the sample
  sizes disagree across result files (`check_run()` in `jrt_display.py`).
- `JRT_INPUT=<csv>` makes the R scripts read another cleaned file, e.g. an archived
  data freeze (the input is printed at the start of `R/01_grm.R`); `JRT_DUPLICATES=<csv>`
  does the same for the duplicate log of notebook 00, which only feeds two counts in the
  design summary.
- R packages: `Rscript install_r_packages.R`. Python (notebooks): `pip install -r requirements.txt`
  in the repo venv.

## Data behind the current results

**Current results: run of 2026-12-10** (`results/logs/run_20261210_104416.log`; notebook 03 re-executed
afterwards). Two changes against the run of 2026-12-08 described below: notebook 00 removes the five
event types that were presented only in the first days of data collection (Clearance, Foul Won,
Dispossessed, Interception, Error; `notebooks/analysis_scope.py`; 447 submitted rows, 208 actions),
and the sheet export of 2026-12-10 (13,542 rows) holds one new rater (R46). Basis now: 11,631
cleaned ratings by 46 raters; 11,600 ratings of 3,666 products by 41 raters after excluding the five
raters with fewer than 15 ratings. The Krippendorff bootstrap was skipped in this run
(`JRT_SKIP_KRIPP_BOOT=1`), so its CI is empty until the pipeline is run again without the flag.
Miscontrol and throw-in stay for now; their exclusion is an open decision (add them to
`EXCLUDED_EVENT_TYPES`). The rest of this section and the section below still describe the run of
2026-12-08. Notebook 05 and the side analyses were not re-run.

`results/` and the notebooks were computed on 2026-12-08 from
`data/processed/ratings_long_clean.csv` as regenerated by notebook 00 on that day
(sheet export of 13,412 rows): 11,868 cleaned ratings by 45 raters; 11,837 ratings of
3,843 products by 40 raters after excluding the five raters with fewer than 15 ratings
(R20, R21, R28, R29, R45). R37 (49 ratings) is no longer excluded individually. One person
had registered a second app account; notebook 00 unifies such accounts before
pseudonymisation from `data/raw/rater_account_merges.csv` (gitignored; columns
`duplicate_user_id`, `canonical_user_id`, `note`).
`reports/data_update_2026-12-08.md` summarises what changed against the run of 2026-12-02.
That earlier basis is kept locally as `data/processed/ratings_long_clean_freeze_2026-12-02.csv`
with its duplicate log; notebook 05 compares the two. Older freezes (2026-11-04 to 2026-11-29)
and their results are in the git history; `JRT_INPUT=<csv> JRT_DUPLICATES=<log> bash run_pipeline.sh`
re-runs the pipeline on any archived cleaned file.

## Integration and cleanup of 2026-12-08

**Analysis freeze.** `results/` is the run of `results/logs/run_20261208_163829.log`
(`run_manifest.csv`, pipeline and diagnostics in one log). It repeats the run of
`run_20261208_140829.log` with the score-ordering groups changed from 1, 2, 3+ to 1, 2, 3, 4, 5+
ratings; only `score_ordering_common.csv` and `raw_mean_vs_grm.csv` (and the panels of
`grm_raw_mean_vs_theta`) differ, every other CSV is identical. Fingerprint: input `data/processed/ratings_long_clean.csv` SHA-256 `f67f3bed…d36aab`,
`results/data/ratings_wide.csv` SHA-256 `45df91f4…7b63d4`, seed 20260713; 13,412 raw rows,
11,868 cleaned, 11,837 analysed ratings of 3,843 products by 40 raters. The recorded commit
`6f26167` is the base commit; the revised R code was not committed when the run and the
diagnostics were made (`r_code_modified_since_commit` is TRUE in both manifests).

**Diagnostics.** Step 4a was first run on 2026-12-08 (`results/logs/diagnostics_20261208_integration.log`)
and again within the final run (`diagnostic_manifest.csv`), with identical outputs. Its outputs reproduce the verified values of
`docs/revision_2026-12-08/methodological_verification_results.md`: the rater-wise tables agree
with `tests/verification_2026-12-08/outputs/` to 5e-15, and the four tables that had been typed
into the manuscript were replaced by the notebook views with identical cells. Outputs in
`results/supplement/`: `common_support_{model_fit,lr_tests,m1_software}.csv`,
`transformed_draw_{reliability_sensitivity,information_sensitivity,replicates}.csv`,
`fit_model_reference_{summary,by_rater,replicates}.csv`,
`nonrecognition_{by_type,by_match,by_action,by_retained_rater,summary}.csv`.

**Reporting view changed.** `tbl-lr-tests` no longer shows the nominal p-value of the descriptive
M1 vs M2 contrast (`lr_tests.csv` keeps it). `tbl-model-fit-full` has shorter headers and column
widths so that its columns do not overlap in the PDF. No number changed.

**Moved out of the project** (nothing was deleted except caches) to the private archive
`~/drive/projects/2-Creativity/11-paper-CAT-methodology-archive/revision_2026-12-08/`, verified
there against `SHA256SUMS.txt` (320 files). It holds pseudonymisation-related files: never publish it.

- `code-revision-08-12/` (temporary revision folder; its documents are also in `docs/revision_2026-12-08/`,
  its scripts and small outputs in `tests/verification_2026-12-08/`, the revised manuscript it supplied
  is `manuscript/manuscript.qmd`).
- `analysis-data/validation_run_20261208/` (from `data/`): separate validation output. All 42 CSVs it
  shares with `results/` are identical (`tests/verification_2026-12-08/compare_runs.py`, 2026-12-08).
- `analysis-data/archive_run_20261208_095800/` (from `data/`): the morning run before the revision.
- `analysis-data/archive_pre_rerun_20261103/` (from `data/`): the freeze before the November re-run.
- `pre_integration_snapshot.tar.gz`: the analysis folder, the revision folder and the manuscript
  source and PDF as they were before the integration.

Removed as regenerable caches: `notebooks/__pycache__/`, `reports/.quarto/`.

**Declutter of the same day.** Finished instruction and report files, earlier run logs, data
freezes before 2026-12-02, the one-off notebooks (`01_data_overview_new_ratings`, `04_score_analysis`,
`jrt-tutorial/`), the standalone `R/krippendorff_by_n_ratings.R` with its CSV, `ANALYSIS_TODO.md`,
five of the seven documents of `docs/revision_2026-12-08/`, the report HTML and the 2026-11-04 report
PDF, and `../rater-exclusion-sensitivity/` were taken out of the repository. All result files,
including those no longer reported, stayed.

## Manuscript embeds

The manuscript embeds objects by label (`{{< embed <notebook>#<label> >}}`). Labels are
unique within a notebook. One label exists in both notebooks
(`fig-grm-reliability-projection`: drawn with the target line in 02, the R figure in 03);
embed only one of the two in a document.

- `02_jrt_results.ipynb`, main paper: `tbl-design-summary`, `fig-category-usage-shares`,
  `tbl-reliability-overview`, `fig-grm-reliability-projection`, `fig-m1-rater-severity`,
  `fig-grm-rater-discrimination-ci`, `fig-grm-rater-information-ci`, `tbl-model-fit`,
  `tbl-score-ordering-common` (rating-count groups and the pooled row for all products),
  `fig-raw-mean-vs-theta`.
- `02_jrt_results.ipynb`, author review (alternative layouts of the three rater figures, no
  layout chosen yet): `fig-rater-visualization-scheme2`, `fig-rater-visualization-scheme3`,
  drawn by `plot_rater_scheme2()` / `plot_rater_scheme3()` in `jrt_display.py`.
- `02_jrt_results.ipynb`, for the supplement (identifier unchanged): `tbl-grm-rater-parameters`,
  `fig-grm-category-response-functions`, `fig-grm-rater-information`.
- `02_jrt_results.ipynb`, legacy: `tbl-grm-reliability-by-n-legacy`,
  `fig-grm-reliability-observed-vs-simulated`.
- `03_jrt_supplement.ipynb`, from the diagnostic step 4a (added 2026-12-08, replacing tables
  typed into the manuscript): `tbl-nonrecognition-by-type` (`nonrecognition_by_type.csv`),
  `tbl-draw-sensitivity` (`transformed_draw_reliability_sensitivity.csv`), `tbl-fit-reference`
  (`fit_model_reference_summary.csv`), `tbl-common-support-fit` (`common_support_model_fit.csv`).
- `03_jrt_supplement.ipynb`: all other labels; Section 9 of the notebook holds the legacy
  displays (`tbl-reliability-overview-legacy`, `tbl-naive-indices-legacy`,
  `fig-grm-rel-consistency`, `tbl-grm-reliability-observed-vs-simulated`).

## Folder layout

```text
.
├── README.md, AUDIT.md
├── requirements.txt          Python (notebooks)
├── install_r_packages.R      R (pipeline in R/)
├── run_pipeline.sh           R/01 ... R/03 + diagnostics + notebooks 02, 03
├── run_diagnostics.sh        R/04_diagnostics.R + notebooks/nonrecognition_summary.py
├── R/                        jrt_functions.R, 01_grm.R, 02_comparison.R, 03_simulations.R, 04_diagnostics.R
│   └── diagnostics/          04 common support, 05 transformed draws, 06 fit reference
├── notebooks/                00, 01, 02, 03, 05, jrt_display.py, nonrecognition_summary.py
├── docs/revision_2026-12-08/ reporting plan and verification results of 2026-12-08
├── tests/verification_2026-12-08/  read-only verification scripts 01–09 and their small outputs
├── data/                     gitignored; raw/creativity-data.xlsx is the manual sheet download, the rest is written by 00
└── results/
    ├── tables/, figures/     outputs of 00 and 01
    ├── data/                 excluded_raters.csv (read by 01), ratings_wide.csv (gitignored)
    ├── main/                 CSVs and figures/ behind the main-paper objects
    ├── supplement/           CSVs and figures/ behind the supplementary objects
    ├── models/               fitted models (.rds, gitignored)
    └── logs/                 run logs, session_info.txt, run_manifest.csv, diagnostic_manifest.csv
```

A CSV goes to `results/main/` if a main-paper object is built from it, otherwise
to `results/supplement/`; `read_res()` in `jrt_display.py` searches both, so the
split is a reporting classification, not a code dependency. A file name may exist in
only one of the folders (checked when the notebooks start).

## Models in brief

- **GRM (retained scoring model).** P(X_nj ≥ k | θ_n) = 1 / (1 + exp(−a_j (θ_n − b_jk))),
  θ ~ N(0, 1), rater-specific discrimination a_j and ordered thresholds b_jk.
  Product scores are EAP estimates with posterior SD; conditional reliability
  rel(θ) = I(θ)/(I(θ) + 1) with SE(θ) = 1/√(I(θ) + 1). The **empirical marginal
  reliability** Var(θ̂)/(Var(θ̂) + mean PSD²) of the actual scores is the primary
  reliability figure; the model-based marginal reliability refers to a hypothetical
  product rated by all raters.
- **Ladder.** M1 RSM (shared thresholds shifted by rater severity, equal slopes;
  `sirt::rm.facets`, the many-facet Rasch model), M2 PCM (rater-specific thresholds),
  M3 GPCM (rater-specific thresholds and slopes). M2 vs M3 (discriminations) is a
  regular likelihood-ratio test. M1 vs M2 (thresholds) is descriptive only: M1 keeps all
  7 categories for every rater, M2 only the categories a rater used. The GRM is compared
  by information criteria only.
  M1 uses `sirt` because `mirt` recodes each rater's observed categories and its RSM
  refuses raters with different numbers of categories.
- **Agreement and consistency indices.** Ordinal Krippendorff's α (agreement of single
  ratings; main paper) and Cronbach's α on the largest fully crossed block (supplement).
  Cronbach's α from pairwise covariances is still computed but no longer reported.
- **Score comparison.** Raw mean, M1, M2 and M3 against the GRM score with one metric,
  by number of ratings (1, 2, 3, 4, 5 or more; author decision of 2026-12-08, the reporting plan
  in `docs/revision_2026-12-08/` still says 1, 2, 3+; `n_group()` in `R/jrt_functions.R`): Kendall's τ-b and the share of product pairs with different
  alternative scores that the GRM orders the other way round (ties in the GRM score are
  not reversals).

## Notes

- Rater IDs are pseudonymised in `00`; the key in `data/raw/` never leaves the machine.
  IDs are permanent: raters in the key keep their pseudonym and new raters get the
  next free number. The key is gitignored and is the only record of the assignment.
- To look up a rater in the raw data: `source("R/jrt_functions.R"); switch_rater_ids(c("R18", "R21"))`
  (and `switch_rater_ids(ids, "pseudonym")` back). Never write its output to `results/`.
  `notebooks/local_rater_lookup.ipynb` (gitignored) shows the original IDs next to the rater tables.
- Only the creativity rating is modelled. `technical_correctness` and `aesthetic_appeal`
  stay in the data but go into no model.
- Raters with fewer than 15 ratings (`MIN_RATINGS_PER_RATER` in `R/jrt_functions.R`) are
  excluded from the whole pipeline (`results/data/excluded_raters.csv`). All 7 categories
  are kept; raters with unused categories are flagged in `results/supplement/category_usage.csv`.
- On top of the cut-off, raters can be excluded individually (`MANUAL_EXCLUDED_RATERS` in
  `R/jrt_functions.R`; reason starts with "manual" in `excluded_raters.csv`). The list is empty
  since 2026-12-08. R37 (then 21 ratings in 4 categories) was excluded so in the 2026-12-02 run
  only: in a GRM fitted with R37 on the 2026-12-02 data,
  its SE(a) was 5.37 (a = 7.42), against 1.30 for the next rater (R26) and a median of 0.34; it
  is the only rater beyond the Tukey far-out fence of SE(a) (Q3 + 3 IQR = 1.41). No rating-count
  cut-off isolated R37, because R38 had fewer ratings (17) but a precise enough discrimination.
  With 49 ratings in all 7 categories (2026-12-08), R37 has a = 3.06 with SE 0.95, inside that fence
  (now 1.34), and is included again.
- `reports/jrt_results_summary.qmd` is the discussion report. It reads the current `results/`
  (files are found by name) and is rendered separately from the pipeline:
  `cd reports && QUARTO_PYTHON=<repo>/.venv/bin/python quarto render jrt_results_summary.qmd`
  (the unresolved venv path; the resolved pyenv interpreter lacks the notebook packages).
