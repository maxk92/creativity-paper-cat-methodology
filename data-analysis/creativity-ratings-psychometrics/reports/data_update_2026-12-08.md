# Data update of 2026-12-08: did anything change?

Compared with the run of 2026-12-02 (freeze `ratings_long_clean_freeze_2026-12-02.csv`).
Krippendorff bootstrap skipped in both runs. Full numbers: `jrt_results_summary.pdf`.

**Short answer: no main conclusion changes.** Reliability is slightly higher, everything else
moves in the second or third decimal.

## Data

| | 2026-12-02 | 2026-12-08 |
|:--|--:|--:|
| Cleaned ratings / raters | 11,009 / 39 | 11,868 / 45 |
| Analysis sample: ratings / products / raters | 10,958 / 3,843 / 34 | 11,837 / 3,843 / 40 |
| Ratings per product, mean / median | 2.85 / 2 | 3.08 / 3 |
| Products with 1 rating / with 3 or more | 795 / 1,494 | 757 / 1,994 |

- R37 is back in (21 → 49 ratings, now all 7 categories); the manual exclusion is removed.
- New raters R40–R44 (44 to 196 ratings) are in. R38 went from 17 to 71, R25 from 138 to 282.
- Excluded (< 15 ratings): R20, R21, R28, R29 and the new R45 (1 rating). **R20, R21, R28 and
  R29 have no new ratings** (13, 9, 7, 1), so of the previously excluded raters only R37 is now eligible.

## Main results

| | 2026-12-02 | 2026-12-08 |
|:--|--:|--:|
| Empirical marginal reliability (GRM) | .710 [.690, .722] | .721 [.704, .734] |
| Median rel_post | .734 | .754 |
| Full-panel (model-based) reliability | .976 | .979 |
| Krippendorff's α (ordinal) | .385 | .382 |
| Simulated reliability at 1 / 2 / 4 ratings | .510 / .688 / .822 | .504 / .681 / .817 |
| Actual design topped up to ≥ 4 ratings | .831 (6,189 ratings added) | .827 (5,331 added) |
| Best model by AIC / by BIC | GRM / M1 | GRM / M1 |
| ΔBIC of the GRM against M1 | 160.5 | 337.1 |
| LR tests M1–M2, M2–M3 | both p < .001 | both p < .001 |
| Score correlation with GRM (M1 / M2 / M3) | .977 / .985 / .996 | .978 / .984 / .996 |
| Raw mean vs GRM, τb (1 / 2 / 3+ ratings) | .776 / .813 / .805 | .769 / .813 / .807 |
| Discrimination, max/min (GPCM) | 8.5 | 8.8 |

- Reliability still passes .80 at 4 ratings per action.
- BIC prefers M1 more clearly than before (six more raters add 42 GRM parameters, 6 in M1).
  The direction of every model comparison is unchanged.
- GRM converged in 171 EM iterations (39 before, without R37); information matrix positive
  definite, condition number 3,140 (4,206 before). 272 parameter draws were rejected to obtain 200 (127 before).

## Raters with broad intervals

Median SE(a) is 0.31. No rater is beyond the far-out fence of SE(a) (1.34), the rule that
isolated R37 last time (then a = 7.42, SE 5.37).

| Rater | n | a [95% CI] | SE(a) | Largest SE(b) | Why flagged |
|:--|--:|--:|--:|--:|:--|
| R18 | 55 | 0.65 [0.14, 1.16] | 0.26 | 2.86 | lowest threshold −6.35 (SE 2.86), only one rating of "1"; lowest discrimination; information 0.13 [0.01, 0.39] |
| R37 | 49 | 3.06 [1.20, 4.93] | 0.95 | 0.51 | widest interval for a |
| R27 | 47 | 3.09 [1.37, 4.81] | 0.88 | 0.48 | wide interval for a; 5 categories, internal gap |
| R26 | 168 | 3.61 [1.90, 5.31] | 0.87 | 0.24 | wide interval for a despite 168 ratings; highest a, strongest overfit (outfit 0.42) |
| R30 | 47 | 2.62 [1.33, 3.90] | 0.66 | 0.49 | SE(a) above twice the median |
| R35 | 91 | 2.48 [1.21, 3.74] | 0.65 | 0.40 | SE(a) above twice the median |
| R44 | 44 | 1.99 [0.76, 3.22] | 0.63 | 0.74 | SE(a) above twice the median (new rater) |

- R18 is the only clear outlier (threshold SEs; flagged by the pipeline's plausibility check as before).
- R37, R27 and R26 form a group with SE(a) near 0.9. R37 no longer stands apart from it.
- No interval for a includes 0. R38, borderline last time (SE 0.58), is now at 1.30 (SE 0.32).
- R25's discrimination dropped from 3.13 to 2.16 after its ratings doubled.

## Open points

- Pairwise Cronbach's α fell from .963 to .942 and now rests on 17 of 40 raters; only 72 of
  1,000 bootstrap replications were computable, so its interval is not usable. The
  crossed-block α (.785, 3 raters, 270 products) is unchanged.
- The Krippendorff interval is still missing (bootstrap skipped).
- The manuscript was not touched.
