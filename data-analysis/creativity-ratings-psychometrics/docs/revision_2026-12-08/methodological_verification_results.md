# Methodological verification results

**Date:** 2026-12-08. **Basis:** the completed run of 8 December (`results/logs/run_20261208_095800.log`),
its saved model objects (`results/models/*.rds`) and `results/data/ratings_wide.csv`.
**Software:** R 4.6.0, mirt 1.46.1, sirt 4.2-133, psych 2.6.5, irr 0.85, MASS 7.3-65; seed 20260713.

All checks below were run locally in R on the saved objects. No model of the pipeline was
refitted for them and nothing in `results/` was changed by them. The scripts are in
`code-revision-08-12/verification/` (numbered as cited below), small result tables in
`verification/outputs/`. Paths are relative to `data-analysis/creativity-ratings-psychometrics/`.

## Summary

| # | Issue | Verdict | Effect on numbers |
|---|---|---|---|
| 1 | Unused categories: estimation, simulation, scoring | No error. Simulation and scoring use the same coding for every rater. | None |
| 2 | Likelihoods, AIC/BIC and LR tests across `sirt` and `mirt` | Likelihoods are comparable. Parameter count of M1 (46) is right. M1 vs M2 is not a regular test (support differs). | None; M1–M2 relabelled as descriptive |
| 3 | Parameter draws, 57.6% rejected | Method limitation, not an error. Rejections come from a few low-count raters. A sensitivity with always-valid draws gives nearly the same intervals. | None; intervals labelled conditional |
| 4 | Krippendorff's ordinal α and its bootstrap | `irr` implements the ordinal metric correctly. Bootstrap rerun: α = .382, 95% CI [.359, .402]. | CI now available |
| 5 | Ties in the ordering comparison | Definition error in the code (a GRM tie counted as a reversal), fixed. No eligible pair is tied in the GRM score, and this is structural. | None |
| 6 | Model-adequacy diagnostics | Reproducible to machine precision. The fixed cut-offs are uninformative on this design: the fitted model itself produces as many flags as observed. | None; interpretation changes |
| 7 | Preprocessing and the 15-rating rule | Consistent. No missing or unparseable timestamps, no tied duplicates. | None |

No finding requires re-estimating a model. One code definition was corrected (issue 5); it
changes no number.

---

## 1. Unused response categories: estimation, simulation and scoring

**Concern.** `mirt` recodes each rater's observed categories to consecutive integers. If
`simdata()` and `fscores(response.pattern = )` used different codings for raters with unused
categories, the projection and top-up simulations would be scored wrongly.

**Investigation** (`verification/01_…R`, `02_…R`).

- Category support of the fitted GRM, from `extract.mirt(mod, "K")` and `"mins"`: 28 raters use all
  7 categories; 12 do not.

  | Raters | Categories used (1–7) | K in mirt | mirt `mins` (0–6 coding) |
  |---|---|---|---|
  | R01, R03, R06, R18, R26, R34, R35, R44 | 1–6 | 6 | 0 |
  | R17 | 1–5 | 5 | 0 |
  | R33 | 2–7 | 6 | 1 |
  | R38 | 2–6 | 5 | 1 |
  | R27 | 1, 2, 3, 4, 6 (internal gap) | 5 | 0 |

- `mirt` stores R27's data recoded to 0–4 (6 → 5th category). For all other raters the stored
  data equal the input.
- `simdata(model = mod, Theta = )` returns, for each rater, `mins + 0 … K−1`: R33 gets 1–6, R27
  gets 0–4. Simulated category shares match `probtrace()` (R27, 20,000 draws: .428/.235/.128/.178/.031
  simulated against .428/.237/.127/.178/.031 expected).
- `fscores(mod, response.pattern = )` subtracts `mins` and then builds the response table with
  `technical = list(customK = K)`, so a value is read as the absolute category index. It does
  **not** re-derive the categories from the pattern matrix. This was the critical point: at k = 1
  each rater has about 50 simulated ratings per replication and about half of the raters miss at
  least one category.
- Test against an independent EAP computed by hand (61 equally spaced points on [−6, 6], prior
  N(0, 1), likelihood from `probtrace()` with the explicit map `value − mins + 1`):

  | Case | Max. absolute EAP difference |
  |---|---|
  | Observed matrix, `fscores(mod)` vs `fscores(response.pattern = wide)` | 0 |
  | Observed matrix, `fscores(mod)` vs hand computation | 1.4 × 10⁻⁶ (PSD 3.2 × 10⁻⁶) |
  | Pattern column with only categories {3, 5}, or with the lowest category absent | < 10⁻⁷ |
  | Projection replicate, k = 1 (20 raters with incomplete simulated category set) | < 5 × 10⁻⁵ |
  | k = 2 (7 raters), k = 4 (3 raters), k = 10 (2 raters) | < 5 × 10⁻⁵ |

  Reliability and squared true-score correlation of these replicates agree to four decimals.
- A single rating maps to a strictly increasing EAP in the category, for every rater.
- Q3 residuals use `extract.mirt(mod, "data")` and `expected.item()` (0-based). For R33 and R38 the
  two differ by the constant `mins` = 1, which does not affect a correlation. Recomputing Q3 with
  consistently 0-based codes reproduces `q3.csv` exactly.

**Result.** No mismatch. Estimation, simulation and scoring use one coding per rater.

**Correction.** None.

**Implication for interpretation (unchanged, but must be stated).** The GRM thresholds of a rater
refer to the boundaries between the categories that rater used (`category_boundaries` in
`rater_parameters.csv`). For R27 one threshold separates 4 from 6. Thresholds with the same
index are therefore not the same boundary for all raters. In the simulations a rater never gives
a category they never used in the data.

## 2. Comparability of likelihoods, information criteria and LR tests

**Concern.** M1 is fitted in `sirt::rm.facets` on the full 0–6 support, M2/M3/GRM in `mirt` on each
rater's observed categories. Are the log-likelihoods on the same scale, is the parameter count
of M1 right, and is the M1–M2 chi-square a valid test?

**Investigation** (`verification/03_…R`, `04_…R`).

*Same likelihood definition.* For each model the marginal log-likelihood
Σₚ log ∫ Πᵣ P(xₚᵣ | θ) φ(θ; 0, σ²) dθ was recomputed from the estimated parameters on an
independent grid (2,001 points on ±10 σ), with no constants dropped.

| Model | Package value | Independent | Latent variance | EM iterations |
|---|---|---|---|---|
| M1 (`sirt`, 321 points on [−8, 8]) | −18,254.05 | −18,254.05 | 0.99117 (σ = 0.99558) | 39 |
| M2 (`mirt`, 61 points) | −17,671.4134 | −17,671.4134 | 1.09304 | 59 |
| M3 | −17,548.5173 | −17,548.5173 | 1 (fixed) | 37 |
| GRM | −17,518.7656 | −17,518.7656 | 1 (fixed) | 171 |

All four are log-likelihoods of the same 11,837 ratings of 3,843 products. Quadrature error is
below 10⁻⁴ in every model.

*Parameter count of M1.* True count: 39 rater locations (40, sum-to-zero; the estimates sum to
−2 × 10⁻¹⁶) + 6 thresholds + 1 latent variance = 46. `rm.facets` reports `ic$np` = 45 = 6 (item) +
38 (rater) + 1 (trait). The source (`sirt:::rm_facets_ic`) computes the rater count as
`RR − b.rater.center`, i.e. it subtracts the option *code* 2 instead of the one constraint. So
`sirt` already counts the variance and is one rater parameter short. The pipeline's 46 is correct;
its comment gave the wrong reason and was corrected. Cross-check: `mirt`'s own rating-scale
model on the 28 raters with all categories has `nest` = 34 = 27 + 6 + 1.

*Parameter counts in mirt.* Free parameters by type (`mod2values`): M2 225 intercepts + latent
variance = 226; M3 and GRM 225 intercepts + 40 slopes = 265. These equal Σ(Kⱼ − 1) + 1 and
Σ(Kⱼ − 1) + 40 with ΣKⱼ = 265.

*Convergence of M1.* `rm.facets` iterates while the largest parameter change exceeds `globconv` =
0.001 or the relative deviance change exceeds `maxdevchange` = 0.1, up to `maxiter` = 1000. It
stopped after 39 iterations, so both criteria were met. The pipeline's `iter < 1000` is equivalent
to the package criterion; it now reads the limit from the function and records the criteria in
the `note` column of `model_fit.csv`.

*Cross-software agreement and common-support sensitivity.* On the 28 raters who used all seven
categories (8,684 ratings, 3,493 products) all four models have the same support and M1 can be
fitted in both packages:

| Model (28 raters) | logLik | Parameters | AIC | BIC |
|---|---|---|---|---|
| M1, `sirt::rm.facets` | −14,122.124 | 34 | 28,312.2 | 28,521.6 |
| M1, `mirt` (`itemtype = "rsm"`) | −14,122.120 | 34 | | |
| M2 | −13,727.748 | 169 | 27,793.5 | 28,834.3 |
| M3 | −13,646.475 | 196 | 27,685.0 | 28,892.0 |
| GRM | −13,626.582 | 196 | 27,645.2 | 28,852.2 |

The two packages differ by 0.004 log-likelihood units for the same model. On common support the
ranking is the same as in the primary analysis: AIC GRM < M3 < M2 < M1, BIC M1 < M2 < GRM < M3.
M1 vs M2: χ² = 788.75, df = 135 = (28 − 1)(7 − 2), regular nesting. M2 vs M3: χ² = 162.55, df = 27.

*M1 vs M2 in the primary analysis.* The partial credit model on a rater's observed categories is
the limit of the full-support partial credit model when the step parameters of the unused
categories go to ±∞. M2's likelihood is therefore the supremum of a model that contains M1, but
it is reached on the boundary of the parameter space, for 12 of 40 raters. The χ² reference
distribution with df = 180 is not established. The value (χ² = 1,165.28) can be reported as a
descriptive difference in deviance.

*M2 vs M3.* Same package, same data, same support. M2 (slopes 1, variance free) is M3 with one
common slope; M3 frees 40 slopes with the variance fixed, 39 more parameters. All M3 slopes are
interior (0.29 to 2.58). Regular nested comparison: χ² = 245.79, df = 39.

**Result.** AIC and BIC are comparable across the four models (same data, same likelihood
definition, N = 3,843 products in every BIC). The parameter counts are right.

**Correction.** Comments and the `note` columns in `R/02_comparison.R` only; `lr_tests.csv` now
labels M1 vs M2 as descriptive. No number changes.

**Implication.** Report M1–M2 as a descriptive deviance difference with the support caveat. The
common-support fit can be cited as a sensitivity result (same ranking). It is not part of the
pipeline; whether it should be is an open decision (see the end).

## 3. Parameter uncertainty and the rejected draws

**Concern.** 200 accepted and 272 rejected draws (57.6%). Conditioning on accepted draws truncates
the sampling distribution.

**Implementation** (`R/01_grm.R`, F1). Draw the 265 free parameters (slopes a₁ and intercepts d in
mirt's slope–intercept form) with `MASS::mvrnorm(1, estimate, V)`, V = Oakes covariance
(`vcov(mod)`). Reject if any a ≤ 0 or any rater's intercepts are not strictly decreasing. For an
accepted draw: fixed-parameter model (`mirt(..., pars = , TOL = NaN)`, 61 quadrature points), EAP
and PSD for all products, one bootstrap sample of the 3,843 products for the empirical
reliability; full-panel reliability and rater information on the θ grid −4 … 4 (step .05) without
product resampling. Percentile limits .025/.975. Seed 20260713.

**Investigation** (`verification/05_…R`). The draw sequence was replayed with the same seed
(reproduces 200/272 exactly) and every attempt was classified.

- V is symmetric and positive definite: smallest eigenvalue 2.7 × 10⁻³, condition number 3,140.
- Reasons, over the 272 rejected attempts: intercepts not ordered only 268; slope not positive
  only 1; both 3.
- 204 rejections (75%) are caused by a single rater, 56 by two, 12 by three or four.
- 22 of 40 raters are never invalid. Share of all 472 attempts in which a rater is invalid:
  R37 23.5%, R30 17.6%, R44 8.3%, R36 5.9%, R32 4.4%, R17 3.2%, R35 2.5%, R34 2.1%, all others below 2%
  (exact counts: `supplement/parameter_draw_rejections_by_rater.csv`). These are raters with few ratings (44 to 96; R32 has 200) and one sparsely used upper
  category.
- The crossings come from adjacent intercepts whose difference is small against its standard
  error: R37 d4–d5 0.57 (SE 0.56, crossing probability .15), R30 d5–d6 1.18 (SE 1.11, .14),
  R37 d5–d6 (.08), R44 d4–d5 (.07). The product of the pairwise non-crossing probabilities is .48,
  close to the observed acceptance rate of .42.
- The accepted draws are hardly shifted: over all 265 parameters the mean of the accepted draws
  is at most 0.19 SE from the estimate.

*Sensitivity with always-valid draws.* Draw on a transformed scale, η = (log a, d₁,
log(d₁ − d₂), …, log(d_{K−2} − d_{K−1})) with covariance G V Gᵀ (delta method), and transform back.
Every draw is a valid GRM, none is rejected. 200 draws, same statistics:

| Quantity | Accepted normal draws (pipeline) | Transformed draws (sensitivity) |
|---|---|---|
| Empirical reliability, with product resampling | [.706, .732] | [.709, .738] |
| Empirical reliability, parameters only | [.708, .730] | [.710, .732] |
| Full-panel reliability | [.9772, .9811] | [.9778, .9814] |
| Rater information, interval width ratio (transformed / accepted) | | median 1.08, range 0.86–1.62 |

(The first column re-evaluates the pipeline's 200 accepted draws with a different product
resampling seed, hence [.706, .732] here against [.704, .734] in `reliability_ci.csv`.)
The largest differences in the information intervals are for R18 (0.014–0.394 against
0.026–0.639), R36, R35 and R37.

**Result.** The rejection rate is a property of the normal approximation for a few poorly
identified thresholds, not a sign of a faulty covariance matrix. The reliability intervals do not
depend on how the invalid region is handled. Information intervals of a few low-count raters are
somewhat wider with transformed draws.

**Correction.** None to the procedure. Added: counters by reason and rater
(`parameter_draw_diagnostics.csv`, `parameter_draw_rejections_by_rater.csv`), attempts and rejection
share in `reliability_ci.csv`. The counters use no random numbers, so the accepted draws and all
intervals are unchanged.

**Implication.** Report the intervals as *conditional 95% intervals (parameter draws restricted to
valid models)*, with the rejection rate. They reflect uncertainty in the rater parameters (and,
for the empirical reliability, in the product sample). They are narrower than a full
confidence interval would be for a second reason that matters more than the truncation: the
asymptotic normal approximation is weak for raters with fewer than 100 ratings.

**Unresolved.** Coverage has not been checked. A parametric bootstrap with refits (about 200 GRM
fits) would do that; not run. Whether to adopt the transformed draws as primary is a
methodological decision (see the end).

## 4. Krippendorff's ordinal alpha and its bootstrap

**Concern.** Is the ordinal distance in `irr::kripp.alpha` the intended one, and what is the
interval on the current data (the 8 December run skipped the bootstrap)?

**Implementation.** `irr::kripp.alpha(t(wide + 1), method = "ordinal")`, raters × products, values
1–7, missing cells allowed. From the source: coincidence matrix o with each unit's pairs weighted
by 1/(mᵤ − 1); n_c its margins; distance δ²(c, k) = (n_c/2 + Σ_{c<g<k} n_g + n_k/2)²;
α = 1 − (n − 1) Σ o_ck δ²_ck / Σ n_c n_k δ²_ck over c < k. This is Krippendorff's ordinal metric,
based on the ranks implied by the category frequencies, not on equal intervals. Products with one
rating contribute no pairs.

**Investigation** (`verification/08_…R`, `09_…R`).

- Krippendorff's (2011) worked example (4 observers, 12 units): `irr` gives ordinal .8154 (published
  .815), nominal .7434 (.743), interval .8491 (.849).
- An independent implementation from the definition (unit × category counts) gives the same value
  on the data to 10 decimals: α = .3816117217. Pairable: 3,086 of 3,843 products, 11,080 of 11,837
  ratings, 40 raters.
- Bootstrap as in the pipeline: resample the 3,843 products with replacement, 1,000 replications,
  seed 20260713 set immediately before the loop, percentile limits. With the independent
  implementation on the same resampling indices: **95% CI [.3592, .4016]**, bootstrap mean .3807,
  SD .0110, no failed replication. `irr` and the independent implementation agree to 10 decimals
  on the replications compared.
- The complete `irr` bootstrap (script 09) gives the same interval, [.3591616, .4016067]; over all
  1,000 replications the two implementations differ by at most 1.3 × 10⁻¹⁵.
- Run time. With 40 raters `irr` needs about an hour for the 1,000 replications (it loops over
  all 780 rater pairs of every product in R), not the 15 minutes documented for the earlier,
  smaller panels. The independent implementation needs about one second.
- For orientation only (not for the paper): interval-metric α = .404, nominal α = .090.

**Result.** α = .382, 95% bootstrap CI [.359, .402].

**Correction.** `JRT_SKIP_KRIPP_BOOT=0` used to skip the bootstrap (any non-empty value did). Now
only 1/true/yes skip it; other non-empty values stop with an error. The bootstrap replications
now use the count-based function (`kripp_alpha_ordinal()` in `R/jrt_functions.R`): same formula,
same resampled products, same values. The estimate itself still comes from `irr`, and every run
checks the function against `irr` on the data and on the first three replications.

**Implication.** The interval treats products as the resampling unit and raters as fixed. It says
nothing about a different panel.

## 5. Ties in the product-ordering comparison

**Concern.** `raw_vs_grm_stats` counted `dx != dr`, so a pair tied in the GRM score counted as a
reversal.

**Investigation** (`verification/07_…R`).

- New helper `score_ordering(alt, ref)` in `R/jrt_functions.R`: eligible pairs = different
  alternative scores; strict reversal = `sign(alt_i − alt_j) · sign(ref_i − ref_j) < 0`; reference
  ties counted separately. Tested against a brute-force double loop and a hand-computed τ-b
  (concordant minus discordant over √((n₀ − n₁)(n₀ − n₂))) on 200 random samples with ties in both
  scores: identical counts, τ-b equal to 10⁻¹².
- `cor(method = "kendall")` is τ-b (tie-corrected in both variables), confirmed by the same test.
- The GRM score has 2,616 distinct values among 3,843 products: 9,174 product pairs are tied
  exactly. Every one of them is a pair with identical response patterns (same raters, same
  ratings): there are 2,616 distinct patterns, one score per pattern and one pattern per score. Such pairs have the same raw mean and the same score in M1–M3, so they are never
  eligible. No two different patterns have GRM scores closer than 10⁻⁸. **Zero reference ties
  among eligible pairs is therefore structural**, not a coincidence of this run.
- Regression values of the instructions are reproduced: τ-b .7694449/.8127351/.8069687, reversal
  shares .0788688/.0682180/.0896474, eligible pairs 232,741/525,961/1,921,038.

**Result.** Definition error confirmed, no numerical effect.

**Correction.** `raw_vs_grm_stats` now uses `score_ordering`; `raw_mean_vs_grm.csv` keeps its columns
and gets `n_pairs_untied_raw` and `n_grm_ties` appended. The common comparison for raw mean, M1, M2
and M3 is new (`results/main/score_ordering_common.csv`); values in `manuscript_update_report.md`.

**Implication.** In the 1-rating group there are only 75 distinct response patterns among 757
products. All model scores are monotone in the single rating of a given rater, so differences
between models in that group come only from how raters are placed relative to each other.

## 6. Model-adequacy diagnostics: reproducibility and interpretation

**Concern.** Are the diagnostics reproducible, and what can be concluded from them?

**Investigation** (`verification/06_…R`).

*Reproducibility.* From the saved model, with the pipeline's seed: infit/outfit equal `rater_fit.csv`
to 10⁻¹⁶; a hand computation of the mean squares (outfit = mean of (x − E)²/W, infit =
Σ(x − E)²/ΣW at the EAP) agrees with `mirt::itemfit` to 5 × 10⁻⁵; pooled S-X² equals the saved
values to 10⁻¹³; Q3 equals `q3.csv` to 10⁻¹⁶.

*What the fitted model itself produces.* 100 data sets were simulated from the fitted GRM on the
actual design (θ ~ N(0, 1), actual rater–product assignment, parameters fixed) and run through the
same diagnostics.

| Diagnostic | Observed | Under the fitted model: mean (95% range) |
|---|---|---|
| Infit, range over raters | 0.43–0.98 | rater means 0.46–0.97 (overall mean 0.75) |
| Outfit, range over raters | 0.42–0.97 | rater means 0.41–0.97 (overall mean 0.71) |
| Raters outside 0.7–1.3 | 18 | 20.0 (17–23) |
| Raters outside their own model reference range | 0 (infit), 0 (outfit) | |
| Mean Q3 (563 computable pairs) | −.194 | −.206 (−.232 to −.183) |
| Pairs flagged (≥ 30 shared products, \|Q3 − mean\| > .2; 170 such pairs) | 38 | 36.3 (28–47) |

- Mean squares below 1 and the 18 flags are what the design produces when the model holds: with
  about three ratings per product the EAP is fitted to the very ratings that are then compared
  with it. The cut-offs 0.7–1.3 assume well-estimated person parameters and do not apply. No
  rater's infit or outfit lies outside the range the model predicts for that rater.
- The same holds for Q3: its negative mean and the number of flagged pairs match the model's own
  behaviour.
- S-X²: 92.3% of the cells are imputed from the fitted model. No rater has p < .05 (smallest
  p = .37). Because the imputed cells follow the model by construction, the statistic is pulled
  towards its null expectation, and averaging statistic and df over imputations is not a validated
  pooling rule. The p-values cannot support a claim of adequate fit.
- C2 is not computable: 130 of 780 rater pairs share no product.

**Result.** The diagnostics are computed correctly and reproducibly. The observed values are
compatible with the fitted model, in the sense of this parametric reference. This is a check of
calibration of the diagnostics, not a powerful test of fit: with this sparsity the diagnostics
would also miss moderate misfit.

**Correction.** None. Comment on S-X² in `R/01_grm.R` corrected ("strongly conservative" replaced by
the statement above).

**Implication.** Do not report "18 of 40 raters flagged" or "38 pairs flagged" as evidence of
misfit or overfit without the reference. Suitable wording: the diagnostics showed no departure
from what the fitted model produces on this design; they have little power here; convergence and
a positive definite information matrix are not evidence of fit.

**Unresolved.** The model reference is not part of the pipeline. Adding it (about 1 minute of
run time) is an open decision.

## 7. Preprocessing and the inclusion criterion of 15 valid ratings

**Concern.** Consistency of the preprocessing with the final rule; the "latest entry" rule for
duplicates if timestamps are missing or tied.

**Investigation.** Notebook 00 cells 9–20 were read and its steps replayed on the local raw file
(no download; no identifiers were written anywhere).

- Raw 13,412 rows → 1,494 "action not recognised" removed → 1 out-of-range value (0) removed →
  11,917 → 49 duplicate rows removed → **11,868** rows, 45 raters, 3,844 products. Replaying the
  notebook's rule reproduces the 11,868 rows of `ratings_long_clean.csv`.
- Timestamps: none missing, none unparseable, all 13,412 in one format (23 characters). The
  concern that a missing timestamp sorts last and would win does not apply to these data.
- Duplicates: 97 rows in 48 rater–product pairs (47 pairs with two entries, one with three). No
  pair has a tied latest timestamp. One pair has conflicting ratings (1 and 2, ten days apart);
  the later one (1) is kept.
- Rule: `R/01_grm.R` counts each rater's ratings in the cleaned file and excludes raters with fewer
  than `MIN_RATINGS_PER_RATER` = 15; `MANUAL_EXCLUDED_RATERS` is empty. Excluded: R20 (13), R21 (9),
  R28 (7), R29 (1), R45 (1): 31 ratings. The smallest retained rater has 44 ratings; no rater is
  near the cut-off. One product loses all its ratings. Final: **11,837 ratings, 3,843 products,
  40 raters**, as in `ratings_wide.csv`, `design_summary.csv` and all model objects.
- The count is of valid ratings after cleaning (after the removal of "not recognised" rows and
  duplicates), which is the intended criterion.
- `results/data/excluded_raters.csv` is written by `R/01_grm.R` and read by `01_data_overview.ipynb`.

**Result.** Consistent. **Correction.** None in the computation. Stale wording about a manual
exclusion was removed from the supplement notebook captions.

---

## Further points checked

- **Scoring quadrature.** `fscores()` is called without `quadpts`; mirt's default for one dimension is
  61 points on [−6, 6]. Confirmed by the hand computation in section 1.
- **Empirical reliability.** `var()` with n − 1; equals `mirt::empirical_rxx` (asserted in the script).
- **Full-panel reliability.** `marginal_rxx(mod)` = .979175; grid version Σ w I/(I + 1) / Σ w with
  w = φ(θ) · 0.05 on −4 … 4 = .979187. The interval belongs to the grid version.
- **Rater information.** Σ I_j(θ) φ(θ) · 0.05 over the grid, weights not renormalised (they sum to
  .99994).
- **M1 severity.** Sum-to-zero confirmed; higher = stricter.
- **Result files.** No CSV name occurs in more than one of `results/main`, `results/supplement`,
  `results/data`. The display helper now stops if one ever does.
- **Run log of 8 December.** Only expected warnings: 20 × "Imputing too much data…"; one NaN in the
  standardised infit statistic (the z-values are not reported); and, from the archival pairwise
  Cronbach's α, "Matrix was not positive definite, smoothing was done" with a NaN in a determinant.
  None concerns a reported result.

## Discrepancies between the supplied documents and the project

1. `manuscript_method_stage2_decisions_updated.qmd` and `manuscript_method_stage2_streamlined.qmd`,
   which the instructions tell me to read, do not exist under those names. The author confirmed
   that the streamlined draft is `manuscript/manuscript.qmd`; its check is in
   `manuscript_update_report.md`, section 9.
2. The audit says the code "adds the latent variance" to `sirt`'s count. The total (46) is right,
   the reason is different (section 2).
3. The audit calls the zero GRM ties "independently verified" for this run. They are structural
   (section 5).
4. The instructions propose moving the projection figure to `02#fig-grm-reliability-projection`.
   `manuscript/manuscript.qmd` currently embeds `03#fig-grm-reliability-projection`. Both now exist
   (see `implementation_report.md`).
5. The instructions list `03#tbl-grm-panel-information`; the object is a figure,
   `03#fig-grm-panel-information` (the instructions note this themselves).
6. `R/02_comparison.R` said "eight raters leave categories unused"; it is 12 on the current data.
   The header also called the M1–M2 test "usable (approximate)". Both corrected.
7. `ANALYSIS_TODO.md` lists the rating-count projection and the rejected-draw diagnostics under
   "deliberately not in the paper". The specification of 8 December supersedes this; a dated note
   was added.
8. `results/logs/session_info_python.json` dates from July 2026 and lists packages of the removed
   Bayesian notebooks. A fresh record is now written when the display notebooks run.

## Open questions for the author

1. **Parameter-draw intervals.** Keep the accepted-draw (conditional) intervals as primary, as
   implemented, or switch to transformed draws? Recommendation: keep, and cite the sensitivity.
2. **Model reference for the fit diagnostics.** Add the 100-replication reference to the pipeline
   and the supplement? Recommendation: yes; it replaces cut-offs that do not apply here.
3. **Common-support sensitivity (28 raters).** Add to the pipeline and supplement, or cite from
   this report only? Recommendation: add as one supplementary table.
4. **Coverage of the intervals.** A refit bootstrap (about 200 fits) has not been run.
