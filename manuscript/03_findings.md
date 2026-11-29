# Findings (update 2026-11-29, data basis 2026-11-29)

This is the results-interpreter output for the re-run on new data. Every value below was re-read from the stored outputs of notebooks 00–03 as they stand after today's re-run, in the precision and format the notebooks print. Nothing was rounded, derived or carried over from the 2026-11-17 file. Where a statement compares printed numbers (for example "lowest", "above 1" or "inside the range"), it is marked *(read off printed values)*, because the notebook does not print the comparison itself. Lines tagged **[CHANGED DIRECTION]** are statements that are qualitatively different from the previous findings file.

Sources:
- **N0** = `data-analysis/creativity-ratings-psychometrics/notebooks/00_data_loading_preprocessing.ipynb`
- **N1** = `.../notebooks/01_data_overview.ipynb`
- **N2** = `.../notebooks/02_jrt_results.ipynb` (main-paper objects)
- **N3** = `.../notebooks/03_jrt_supplement.ipynb` (supplementary objects)

Labels found: N0 has 1, N1 has 6, N2 has 14 and N3 has 32, for 53 in total. These are the same labels as before. Every label below has at least one finding.

Formatting as printed (same conventions as before, plus one change):
- N0 prints raw `to_markdown` with no thousands separators.
- N1 `show_table` prints no thousands separators. A column containing any non-integer prints 3 decimals.
  - **New:** the IQR column of `tbl-overview-rater-response-styles` now prints 3 decimals (for example "1.000"), because R36's IQR is 3.750.
- N2/N3 print thousands separators, 3 decimals for non-integers, "< .001" for p and "–" for missing values.
  - `est_se` prints estimate (SE) to 2 decimals. `est_ci` prints estimate [low, high].
  - `tbl-sensitivity-rater-exclusion` prints 5 decimals.
  - `tbl-rater-overview` is hand-formatted: 2 decimals, no thousands separator.

**Abbreviations in this file:**
- Purely supplementary per-rater tables are given as compact inline lists rather than full tables.
- `tbl-grm-information-summary` (F3.18) is abbreviated to its extremes. Full rows are in N3 and `results/supplement/rater_information_summary.csv`.
- For `tbl-category-usage` (F3.4), the full rows are given only for raters that are new or changed. Unchanged rows are marked as such.

---

## Headline numbers

| Quantity | Value as printed | Source label |
|---|---|---|
| Ratings / products / raters (analysed) | 10,856 / 3,843 / 34 | `tbl-design-summary` (N2) |
| Empirical marginal reliability of the obtained GRM scores | 0.706, 95% CI [0.686, 0.719] (200 parameter draws) | `tbl-grm-reliability-ci`, `tbl-reliability-overview` (N3) |
| Model-based marginal reliability, hypothetical full panel | 0.978, 95% CI [0.975, 0.981] (200 parameter draws) | same |
| Krippendorff's alpha (ordinal) | 0.386, 95% bootstrap CI [0.361, 0.407], 1,000 replications; 34 raters, 3,041 products | `tbl-naive-indices`, `tbl-reliability-overview` (N3) |
| Cronbach's alpha, pairwise covariances | 0.963, 95% CI [0.937, 0.972] (bootstrap, 508 of 1,000 replications computable, approximate); 19 raters, 1,950 products; removed: R37;R38;R26;R35;R36;R33;R34;R31;R22;R12;R19;R14;R02;R27;R17 | same |
| Cronbach's alpha, fully crossed block | 0.785, 95% CI [0.736, 0.823] (1,000 replications); 3 raters, 270 products (rater IDs **not printed**) | same |
| BIC, M1 vs GRM | M1 33,758.5 (ΔBIC 0.0); GRM 33,907.9 (ΔBIC 149.4) | `tbl-model-fit` (N2); Δ from unlabelled cell `mfdelta01` (N2) |
| BIC, M1 vs M2 | M1 33,758.5; M2 33,919.9 (ΔBIC to best 161.3; M1 is the best model on BIC) | `tbl-model-fit`; Δ from cell `mfdelta01` |
| BIC, M2 vs M3 | M2 33,919.9; M3 33,960.7 (ΔBIC to best: M2 161.3, M3 202.2); the M3 − M2 difference is **not printed** | `tbl-model-fit`; Δ from cell `mfdelta01` |
| M1 severity range | −1.320 (SE 0.067, R31) to 1.363 (SE 0.057, R06); span 2.684 logits **[CHANGED DIRECTION: the most lenient rater is now R31, not R19]** | N2 stdout below `fig-m1-rater-severity` |
| GRM discrimination range | R18 0.65 (0.26) to R37 7.63 (5.69) **[CHANGED DIRECTION: the maximum is now R37, not R26]** | `tbl-grm-rater-parameters` (N2) |
| M3 discrimination range | R18 0.302 (SE 0.138) to R37 6.343 (SE 4.925); ratio max/min 21.034 **[CHANGED DIRECTION: the maximum is now R37]** | `tbl-discrimination-m3`, `tbl-discrimination-summary` (N3) |
| Smallest k with simulated reliability ≥ .80 | 4 (unchanged) | N2 stdout, cell `49c2492b` |
| Simulated actual design topped up to at least 4 ratings per product | 0.833 [0.828, 0.837] | `tbl-grm-reliability-min-ratings`, `tbl-reliability-overview` (N3) |

---

## N0: Data loading and preprocessing

**F0.1 Raw export, account merge and pseudonymisation**
- **Finding:** The sheet export has 12397 rows. One duplicate account was merged (200 rows relabelled). The pseudonym key now holds 38 raters, 8 of them new in this download.
- **Linked object:** none. The values are stdout of cells `520638b8` and `fdbdb3b4`.
- **Numbers:**
  - "Downloaded 12397 rows."
  - "Account merges: 1 duplicate account(s), 200 rows relabelled to the canonical account."
  - "Raters in the key: 38; new in this download: 8 (key saved to data/raw/rater_pseudonym_key.csv)"
  - Cell `722729d7`: "Event details saved: … (4284 actions)"
- **Direction/comparison:** —
- **Caveats in data:**
  - The merge runs before pseudonymisation, and no original IDs are printed.
  - N0 does not print which pseudonym is the merged rater. That this is R22 comes from the task brief, not from N0.

**F0.2 Cleaning steps**
- **Finding:** Six logged cleaning steps reduced 12397 raw rows to 10886 rows. The first step, merge_rater_accounts, removes no rows.
- **Linked object:** `tbl-cleaning-log`
- **Numbers (as printed):**

  | step | n_rows_before | n_rows_after | n_rows_affected | description |
  |---|---|---|---|---|
  | merge_rater_accounts | 12397 | 12397 | 0 | 200 rows from 1 duplicate account(s) relabelled to the person's canonical account (no rows removed) |
  | drop_action_not_recognized | 12397 | 10918 | 1479 | Rows where the rater flagged the action as not recognized were excluded |
  | drop_missing_id | 10918 | 10918 | 0 | Rows with missing action_id/rater_id removed |
  | drop_out_of_range | 10918 | 10917 | 1 | Rating values outside {1,...,7} or non-integer removed |
  | drop_missing_rating | 10917 | 10917 | 0 | Rows with missing or non-convertible rating removed |
  | resolve_duplicates | 10917 | 10886 | 31 | Duplicates resolved: latest entry per (action_id, rater_id) kept |

- **Caveats in data:**
  - "Rows flagged as action_not_recognized: 1479".
  - Missing action_id 0, missing rater_id 0, non-convertible values 0.
  - The single out-of-range value is again a rating of 0.0 by R04.
  - The duplicate rule is unchanged ("latest timestamp is kept").

**F0.3 Duplicates**
- **Finding:** 61 rows had a duplicated (action_id, rater_id) combination. Resolving them removed 31 rows.
- **Linked object:** none (stdout of `72468670`). The pair counts are in N2 `tbl-design-summary`.
- **Numbers:**
  - N0 stdout: "Rows with a duplicate (action_id, rater_id) combination: 61" and "Cleaning complete: 10918 -> 10886 rows."
  - N2: "duplicate pairs resolved in 00: 30" and "duplicate pairs conflicting: 1".
- **Direction/comparison:** The printed listing in N0 is now truncated ("..."). The following can be seen only in `results/tables/flagged_duplicate_rater_action_pairs.csv`, **not in the notebook printout**:
  - The R22 combination appears three times.
  - The conflicting pair is R14 with ratings 1.0 and 2.0.
- **Caveats in data:** —

**F0.4 Cleaned data before exclusion**
- **Finding:** The cleaned file has 10886 rows from 38 raters and 3844 actions.
- **Numbers:** "Cleaned data saved: … (10886 rows)", "Raters: 38", "Actions: 3844", "Warnings collected: 3".
- **Caveats in data:** These counts are before the exclusion of raters with fewer than 15 ratings.

---

## N1: Data overview (after exclusion)

**F1.1 Exclusion and sample size**
- **Finding:** Of 10886 loaded ratings, 30 ratings from 4 raters with fewer than 15 ratings were excluded. That leaves 10856 ratings of 3843 products by 34 raters. **[CHANGED DIRECTION: 4 excluded raters instead of 5; R22 is no longer excluded]**
- **Numbers:**
  - "Loaded 10886 ratings; excluded 30 ratings from 4 raters with fewer than 15 ratings (R20, R21, R28, R29); 10856 ratings remain."
  - "Total ratings: 10856"; "Distinct products: 3843"; "Distinct raters: 34"
  - "Average ratings per product: 2.82"; "Average ratings per rater: 319.3"

**F1.2 Ratings per product and per rater**
- **Finding:** 802 products have 1 rating, 1631 have 2 and 1410 have 3 or more. The maximum is 14 ratings per product. Raters gave between 17 and 1174 ratings.
- **Linked object:** `tbl-overview-ratings-per-action`
- **Numbers (as printed):**
  - n_ratings 10856; n_products 3843; n_raters 34
  - n_products_1_rating 802; n_products_2_ratings 1631; n_products_3plus_ratings 1410
  - share_products_1_rating 0.209; share_products_2_ratings 0.424; share_products_3plus_ratings 0.367
  - max_ratings_per_product 14; mean_ratings_per_product 2.825; harmonic_mean_ratings_per_product 1.958
  - median_ratings_per_rater 252; min_ratings_per_rater 17; max_ratings_per_rater 1174
- **Distribution of products by number of ratings** (stdout of `3b12b8bf`): 1: 802; 2: 1631; 3: 644; 4: 155; 5: 107; 6: 176; 7: 145; 8: 93; 9: 44; 10: 26; 11: 11; 12: 5; 13: 3; 14: 1.
- **Cumulative counts ("k or more ratings"):** 1: 3843; 2: 3041; 3: 1410; 4: 766; 5: 611; 6: 504; 7: 328; 8: 183; 9: 90; 10: 46; 11: 20; 12: 9; 13: 4; 14: 1.
- **Ratings per rater (ascending):** R38 17; R37 21; R27 47; R30 47; R17 52; R18 55; R36 66; R15 73; R35 91; R34 96; R33 115; R25 138; R26 168; R31 193; R22 194; R32 200; R19 250; R13 254; R12 264; R14 327; R16 357; R11 369; R10 383; R09 400; R24 481; R06 520; R08 522; R07 547; R23 589; R04 620; R05 633; R03 720; R02 873; R01 1174.
- **Direction/comparison** *(read off printed values)*:
  - The two raters with the fewest ratings are R38 (17) and R37 (21). They are below the old ~50 group of R27 47, R30 47, R17 52 and R18 55. **[CHANGED DIRECTION: the minimum is no longer 47]**
  - R26 now has 168 ratings (previously 136).
- **Caveats in data:** The rows from 10 ratings up rest on 26, 11, 5, 3 and 1 products.

**F1.3 Connectivity and rater overlap**
- **Finding:** There is one connected component (3843 products, 34 raters). A rater's overlap with their best-connected partner ranges from 13 (R38) to 416 (R23, R24). **[CHANGED DIRECTION: the minimum is now R38, not R30]**
- **Linked object:** `fig-overview-rater-overlap` (values from the stdout of `bacf60d8` and `aa371443`).
- **Numbers:**
  - "Number of connected components: 1"
  - Best-partner overlap: R38 13, R37 19, R36 20, R35 31, R34 32, R33 38, R30 41, R27 42, R17 44, R19 47, R18 50, R26 59, R15 64, R31 68, R22 76, R14 114, R25 125, R12 145, R09 147, R13 154, R10 157, R32 174, R05 190, R08 191, R06 240, R02 257, R04 257, R16 307, R03 329, R01 329, R11 357, R07 371, R24 416, R23 416.

**F1.4 Distribution of all ratings**
- **Finding:** Categories 1 and 2 hold the largest shares of all ratings, and category 7 the smallest.
- **Linked object:** `fig-overview-rating-distribution` (stdout of `31873726`).
- **Numbers:**

  | Category | n | share |
  |---|---|---|
  | 1 | 2498 | 0.230103 |
  | 2 | 2713 | 0.249908 |
  | 3 | 2132 | 0.196389 |
  | 4 | 1614 | 0.148674 |
  | 5 | 1163 | 0.107130 |
  | 6 | 555 | 0.051124 |
  | 7 | 181 | 0.016673 |

- **Direction/comparison:** Frequencies decrease from category 2 to category 7. *(read off printed values)*

**F1.5 Rater response styles**
- **Finding:** Rater means range from 1.760 (R06) to 4.508 (R31). Thirteen raters used fewer than 7 categories. **[CHANGED DIRECTION: the highest mean is now R31, not R19; 13 raters instead of 8]**
- **Linked object:** `tbl-overview-rater-response-styles`, `fig-overview-rater-response-styles`
- **Numbers (abbreviated; full table in N1 and `results/tables/rater_descriptive_statistics.csv`).** Each entry reads Rater: n | mean | SD | categories used | share 1 | share 7 | share middle | entropy. Raters are sorted by mean.
  - R06: 520 | 1.760 | 1.111 | 6 | 0.579 | 0.000 | 0.192 | 1.191
  - R37: 21 | 1.905 | 1.044 | 4 | 0.476 | 0.000 | 0.286 | 1.235
  - R34: 96 | 2.010 | 1.310 | 6 | 0.479 | 0.000 | 0.229 | 1.340
  - R27: 47 | 2.064 | 1.241 | 5 | 0.447 | 0.000 | 0.277 | 1.337
  - R17: 52 | 2.077 | 1.296 | 5 | 0.481 | 0.000 | 0.327 | 1.367
  - R01: 1174 | 2.164 | 1.022 | 6 | 0.287 | 0.000 | 0.315 | 1.358
  - R35: 91 | 2.165 | 1.515 | 6 | 0.495 | 0.000 | 0.264 | 1.410
  - R14: 327 | 2.223 | 1.364 | 7 | 0.413 | 0.006 | 0.318 | 1.494
  - R32: 200 | 2.285 | 1.419 | 7 | 0.410 | 0.015 | 0.350 | 1.522
  - R11: 369 | 2.333 | 1.397 | 7 | 0.344 | 0.003 | 0.309 | 1.532
  - R07: 547 | 2.404 | 1.406 | 7 | 0.335 | 0.004 | 0.353 | 1.580
  - R30: 47 | 2.638 | 1.750 | 7 | 0.383 | 0.043 | 0.383 | 1.670
  - R05: 633 | 2.716 | 1.554 | 7 | 0.251 | 0.019 | 0.382 | 1.700
  - R03: 720 | 2.750 | 1.402 | 6 | 0.224 | 0.000 | 0.493 | 1.643
  - R26: 168 | 2.815 | 1.289 | 6 | 0.155 | 0.000 | 0.512 | 1.612
  - R04: 620 | 2.821 | 1.628 | 7 | 0.265 | 0.008 | 0.405 | 1.715
  - R10: 383 | 2.997 | 1.311 | 7 | 0.065 | 0.005 | 0.488 | 1.564
  - R08: 522 | 3.000 | 1.545 | 7 | 0.193 | 0.013 | 0.492 | 1.761
  - R25: 138 | 3.029 | 1.249 | 6 | 0.130 | 0.000 | 0.638 | 1.602
  - R02: 873 | 3.032 | 1.841 | 7 | 0.276 | 0.052 | 0.391 | 1.822
  - R36: 66 | 3.061 | 2.030 | 7 | 0.258 | 0.076 | 0.227 | 1.745 (IQR 3.750)
  - R16: 357 | 3.084 | 1.285 | 7 | 0.104 | 0.008 | 0.622 | 1.639
  - R22: 194 | 3.268 | 1.377 | 7 | 0.062 | 0.005 | 0.582 | 1.659
  - R12: 264 | 3.360 | 1.152 | 7 | 0.042 | 0.004 | 0.735 | 1.547
  - R15: 73 | 3.466 | 1.700 | 7 | 0.096 | 0.027 | 0.452 | 1.793
  - R23: 589 | 3.469 | 1.531 | 7 | 0.110 | 0.029 | 0.625 | 1.799
  - R09: 400 | 3.643 | 1.819 | 7 | 0.158 | 0.055 | 0.495 | 1.903
  - R38: 17 | 3.647 | 1.169 | 5 | 0.000 | 0.000 | 0.765 | 1.499
  - R13: 254 | 3.681 | 1.116 | 7 | 0.016 | 0.004 | 0.799 | 1.520
  - R24: 481 | 3.715 | 1.504 | 7 | 0.071 | 0.019 | 0.630 | 1.787
  - R18: 55 | 3.836 | 1.259 | 6 | 0.018 | 0.000 | 0.764 | 1.584
  - R19: 250 | 4.012 | 1.646 | 7 | 0.068 | 0.064 | 0.580 | 1.865
  - R33: 115 | 4.078 | 1.171 | 6 | 0.000 | 0.017 | 0.800 | 1.554
  - R31: 193 | 4.508 | 1.585 | 7 | 0.026 | 0.109 | 0.570 | 1.821
- **Direction/comparison** *(read off printed values)*:
  - R31 has the highest raw mean and R06 the lowest. R19 (4.012) is now third, after R31 and R33. **[CHANGED DIRECTION]**
  - SD ranges from 1.022 (R01) to 2.030 (R36). **[CHANGED DIRECTION: the maximum was R02 1.841]**
  - The share of category 1 ranges from 0.579 (R06) to 0.000 (R33, R38). **[CHANGED DIRECTION: the minimum was R13 0.016]**
  - The share of category 7 is highest for R31 (0.109). **[CHANGED DIRECTION: it was R19 0.064]**
  - The middle share is highest for R33 (0.800), then R13 (0.799), R38 (0.765), R18 (0.764) and R12 (0.735). It is lowest for R06 (0.192). **[CHANGED DIRECTION: R13 is no longer highest]**
  - Entropy ranges from 1.191 (R06) to 1.903 (R09), unchanged.
  - Raters using fewer than 7 categories:
    - R37 (4)
    - R27, R17 and R38 (5 each)
    - R06, R34, R01, R35, R03, R26, R25, R18 and R33 (6 each)
- **Caveats in data:**
  - R09's mean prints as 3.642 in the `round(3)` output of `fb6df84b` and as 3.643 in the labelled table.
  - R38 (17) and R37 (21) rest on very few ratings.

**F1.6 Degree distributions**
- **Finding:** "Raters with <= 2 rated products: 0" (`fig-overview-degree-distributions`).

---

## N2: Main-paper objects

### Data basis

**F2.1 Design summary**
- **Finding:** The models use 10,856 ratings of 3,843 products by 34 raters. Matrix fill is 0.083, with one component. 90 of 561 rater pairs share no products.
- **Linked object:** `tbl-design-summary`
- **Numbers (as printed):**
  - n ratings 10,856; n products 3,843; n raters 34
  - min ratings per rater (exclusion cut-off) 15
  - raters excluded R20;R21;R28;R29; ratings excluded 30; products dropped 1
  - n categories 7; scale 1-7; internal coding rating - 1 (0-6)
  - ratings per product: mean 2.825; median 2; min 1; max 14; harmonic mean 1.958
  - products with 1 rating 802
  - ratings per rater: min 17; max 1,174
  - matrix fill 0.083; n components 1
  - rater pairs total 561; rater pairs without overlap 90; rater pairs overlap median 10
  - raters with category gaps 13; raters with internal gap 1
  - duplicate pairs resolved in 00: 30; duplicate pairs conflicting: 1
- **Caveats in data:**
  - Retained raters in every rater table: R01–R19, R22–R27, R30–R38. **[CHANGED DIRECTION: R22 and R31–R38 are added]**
  - The note still says missing ratings are "left out of the likelihood, not imputed."

**F2.2 Category use per rater (figure)**
- `fig-category-usage-shares` prints no separate numbers. It is drawn from the same data as `tbl-category-usage` (F3.4).

### Scoring model

**F2.3 Information criteria**
- **Finding:** The GRM has the lowest AIC and SABIC. M1 has the lowest BIC, and the GRM's ΔBIC is 149.4.
- **Linked object:** `tbl-model-fit`. The deltas come from the unlabelled cell `mfdelta01` directly below it, which is not an embedded object.
- **Numbers (as printed, one decimal):**

  `tbl-model-fit` (caption ends "... log-likelihood, number of parameters and information criteria."):

  | Model | Software | Family | Log-likelihood | Parameters | AIC | BIC | SABIC |
  |---|---|---|---|---|---|---|---|
  | M1 (rating-scale MFRM) | sirt::rm.facets | adjacent category | -16,714.2 | 40 | 33,508.4 | 33,758.5 | 33,631.4 |
  | M2 (partial-credit MFRM) | mirt | adjacent category | -16,188.2 | 187 | 32,750.4 | 33,919.9 | 33,325.7 |
  | M3 (GPCM) | mirt | adjacent category | -16,072.4 | 220 | 32,584.8 | 33,960.7 | 33,261.7 |
  | GRM | mirt | cumulative (not in LR ladder) | -16,046.0 | 220 | 32,532.0 | 33,907.9 | 33,208.8 |

  Cell `mfdelta01` (difference to the best model on each criterion):

  | Model | ΔAIC | ΔBIC | ΔSABIC |
  |---|---|---|---|
  | M1 (rating-scale MFRM) | 976.3 | 0.0 | 422.6 |
  | M2 (partial-credit MFRM) | 218.3 | 161.3 | 116.8 |
  | M3 (GPCM) | 52.8 | 202.2 | 52.8 |
  | GRM | 0.0 | 149.4 | 0.0 |

- **Direction/comparison** *(read off printed values)*:
  - AIC and SABIC rank GRM < M3 < M2 < M1. BIC ranks M1 < GRM < M2 < M3. These are the same orders as before.
  - The GRM's ΔBIC rose from 0.416 (previous data basis, printed then with three decimals) to 149.4. M1 and the GRM are no longer close on BIC. **[CHANGED DIRECTION: no longer a near-tie]**
  - M3 and the GRM both have 220 parameters.
  - Because M1 is best on BIC, M2's ΔBIC (161.3) is the printed M2 − M1 BIC difference. Because the GRM is best on AIC and SABIC, M3's ΔAIC and ΔSABIC (both 52.8) are the printed M3 − GRM differences.
- **Caveats in data:**
  - Pairwise differences that are not a Δ to the best model (for example BIC M3 − M2, AIC M2 − M3, AIC M2 − M1) are **not printed** anywhere.
  - Display changed on 2026-11-29 (no refit). `tbl-model-fit` now prints one decimal and no Δ columns, and the Δ values are printed with one decimal in `mfdelta01`.
  - The GRM's fit values are also printed with three decimals in `tbl-grm-convergence` (N3): -16,046.012; 220; 32,532.025; 33,907.907; 33,208.849. This is unchanged (see F3.5). So the GRM row exists in two printed precisions.

**F2.4 Product-level reliability by number of ratings**
- **Finding:** Mean rel_post rises from 0.516 (1 rating, 802 products) to 0.956 (14 ratings, 1 product). It decreases once, from 0.918 at 9 to 0.912 at 10, and is equal at 12 and 13 (0.937).
- **Linked object:** `tbl-grm-reliability-by-n`
- **Numbers (as printed):**

  | Ratings per product | Products | Mean rel_post | Median rel_post | Mean rel_info | Mean PSD |
  |---|---|---|---|---|---|
  | 1 | 802 | 0.516 | 0.540 | 0.536 | 0.690 |
  | 2 | 1,631 | 0.698 | 0.709 | 0.712 | 0.543 |
  | 3 | 644 | 0.763 | 0.772 | 0.774 | 0.481 |
  | 4 | 155 | 0.808 | 0.823 | 0.812 | 0.433 |
  | 5 | 107 | 0.850 | 0.858 | 0.855 | 0.385 |
  | 6 | 176 | 0.878 | 0.884 | 0.881 | 0.346 |
  | 7 | 145 | 0.893 | 0.898 | 0.899 | 0.324 |
  | 8 | 93 | 0.903 | 0.910 | 0.906 | 0.309 |
  | 9 | 44 | 0.918 | 0.922 | 0.917 | 0.284 |
  | 10 | 26 | 0.912 | 0.925 | 0.915 | 0.290 |
  | 11 | 11 | 0.923 | 0.930 | 0.922 | 0.275 |
  | 12 | 5 | 0.937 | 0.927 | 0.938 | 0.247 |
  | 13 | 3 | 0.937 | 0.944 | 0.937 | 0.249 |
  | 14 | 1 | 0.956 | 0.956 | 0.954 | 0.211 |

- **Direction/comparison** *(read off printed values)*:
  - Mean rel_post dips at 10 and is flat between 12 and 13. **[CHANGED DIRECTION: it previously rose at every step except 10]**
  - Median rel_post dips at 12 (0.927 against 0.930 at 11). **[CHANGED DIRECTION: the dip was at 11]**
  - Mean PSD rises at 10 (0.290 against 0.284) and at 13 (0.249 against 0.247). **[CHANGED DIRECTION: it was flat at 9/10]**
  - Mean rel_post first reaches at least 0.80 at 4 ratings (0.808).
  - No mean reaches 0.978.
- **Caveats in data:** The rows for 10–14 rest on 26, 11, 5, 3 and 1 products.

**F2.5 Observed vs simulated (figure) and smallest k**
- **Finding:** k = 4 is still the smallest k with simulated empirical reliability of at least .80.
- **Linked object:** `fig-grm-reliability-observed-vs-simulated`, stdout of `49c2492b`.
- **Numbers:**
  - "50 replications of 2000 simulated products per k; seed 20260713."
  - "Smallest k with simulated empirical reliability of at least .80: 4."
  - The annotation lines of the figure use 0.833 (at least 4 ratings) and 0.978 (model-based), as printed in N3.
- **Simulation assumptions:** the VERBATIM text of markdown `16431696` is unchanged from the previous file.

### Raters

**F2.6 M1 severity**
- **Finding:** "M1 severity ranges from -1.320 (SE 0.067, R31) to 1.363 (SE 0.057, R06): a span of 2.684 logits." **[CHANGED DIRECTION: the most lenient rater is R31, not R19]**
- **Linked object:** `fig-m1-rater-severity`, stdout of `f52ad063`.
- **Direction/comparison:** R31 also has the highest raw mean (4.508), and R06 the lowest (1.760). *(read off printed values)*
- **Caveats in data:** The SEs of the other raters' severities are **not printed**.

**F2.7 GRM rater parameters**
- **Finding:** GRM discrimination a ranges from 0.65 (R18, SE 0.26) to 7.63 (R37, SE 5.69). **[CHANGED DIRECTION]**
- **Linked object:** `tbl-grm-rater-parameters`
- **Numbers (as printed; estimate (SE)):**

  | Rater | Ratings | a | b1 | b2 | b3 | b4 | b5 | b6 |
  |---|---|---|---|---|---|---|---|---|
  | R01 | 1,174 | 1.78 (0.12) | -0.83 (0.06) | 0.59 (0.05) | 1.80 (0.09) | 2.88 (0.16) | 3.98 (0.29) | – |
  | R02 | 873 | 2.43 (0.25) | -0.69 (0.06) | -0.02 (0.05) | 0.41 (0.05) | 0.92 (0.06) | 1.42 (0.08) | 2.07 (0.12) |
  | R03 | 720 | 1.84 (0.16) | -1.12 (0.08) | -0.16 (0.06) | 0.76 (0.07) | 1.29 (0.10) | 2.50 (0.19) | – |
  | R04 | 620 | 1.86 (0.19) | -0.81 (0.08) | 0.15 (0.06) | 0.68 (0.07) | 1.14 (0.09) | 2.14 (0.15) | 3.57 (0.33) |
  | R05 | 633 | 2.41 (0.22) | -0.83 (0.07) | 0.11 (0.05) | 0.64 (0.06) | 1.25 (0.08) | 1.83 (0.11) | 2.67 (0.18) |
  | R06 | 520 | 3.26 (0.46) | 0.23 (0.05) | 0.96 (0.07) | 1.51 (0.09) | 2.17 (0.15) | 2.58 (0.20) | – |
  | R07 | 547 | 1.85 (0.15) | -0.53 (0.07) | 0.46 (0.07) | 1.16 (0.09) | 1.84 (0.12) | 2.64 (0.19) | 4.08 (0.45) |
  | R08 | 522 | 2.08 (0.22) | -1.18 (0.09) | -0.29 (0.06) | 0.40 (0.07) | 1.13 (0.09) | 1.94 (0.14) | 3.07 (0.26) |
  | R09 | 400 | 0.97 (0.15) | -1.96 (0.29) | -0.95 (0.17) | -0.04 (0.12) | 0.71 (0.14) | 1.75 (0.24) | 3.39 (0.46) |
  | R10 | 383 | 2.57 (0.34) | -1.96 (0.14) | -0.22 (0.07) | 0.40 (0.07) | 1.02 (0.10) | 1.93 (0.17) | 3.08 (0.38) |
  | R11 | 369 | 1.95 (0.19) | -0.47 (0.08) | 0.62 (0.08) | 1.18 (0.10) | 1.68 (0.13) | 2.69 (0.24) | 4.06 (0.59) |
  | R12 | 264 | 2.74 (0.43) | -2.05 (0.20) | -0.89 (0.10) | 0.22 (0.08) | 1.37 (0.12) | 2.26 (0.20) | 3.61 (0.48) |
  | R13 | 254 | 1.57 (0.21) | -3.31 (0.46) | -1.51 (0.18) | -0.31 (0.11) | 1.12 (0.15) | 2.52 (0.30) | 4.26 (0.77) |
  | R14 | 327 | 2.08 (0.35) | -0.20 (0.09) | 0.58 (0.09) | 1.15 (0.12) | 2.03 (0.20) | 2.74 (0.29) | 3.58 (0.47) |
  | R15 | 73 | 2.64 (0.50) | -1.68 (0.24) | -0.22 (0.14) | 0.27 (0.13) | 0.66 (0.14) | 1.33 (0.20) | 2.73 (0.43) |
  | R16 | 357 | 2.45 (0.21) | -1.55 (0.11) | -0.53 (0.07) | 0.45 (0.07) | 1.37 (0.10) | 2.41 (0.17) | 3.28 (0.30) |
  | R17 | 52 | 1.67 (0.49) | -0.20 (0.21) | 0.46 (0.23) | 1.18 (0.37) | 1.78 (0.51) | – | – |
  | R18 | 55 | 0.65 (0.26) | -6.37 (2.88) | -2.66 (1.14) | -0.53 (0.48) | 0.96 (0.56) | 4.34 (1.70) | – |
  | R19 | 250 | 2.17 (0.41) | -1.86 (0.22) | -0.96 (0.13) | -0.37 (0.10) | 0.32 (0.09) | 1.07 (0.14) | 2.03 (0.23) |
  | R22 | 194 | 1.45 (0.24) | -2.37 (0.35) | -0.53 (0.14) | 0.39 (0.13) | 1.10 (0.18) | 2.56 (0.36) | 4.47 (0.88) |
  | R23 | 589 | 1.70 (0.12) | -1.78 (0.12) | -0.94 (0.08) | 0.02 (0.06) | 0.82 (0.08) | 1.87 (0.13) | 2.89 (0.21) |
  | R24 | 481 | 2.55 (0.19) | -1.78 (0.11) | -0.83 (0.07) | -0.17 (0.06) | 0.51 (0.06) | 1.41 (0.09) | 2.74 (0.19) |
  | R25 | 138 | 3.11 (0.46) | -1.25 (0.14) | -0.45 (0.09) | 0.35 (0.09) | 1.28 (0.13) | 2.40 (0.33) | – |
  | R26 | 168 | 4.74 (1.84) | -1.01 (0.12) | -0.10 (0.08) | 0.59 (0.10) | 1.40 (0.15) | 2.24 (0.24) | – |
  | R27 | 47 | 2.88 (0.81) | -0.23 (0.15) | 0.48 (0.17) | 0.94 (0.22) | 2.22 (0.50) | – | – |
  | R30 | 47 | 2.70 (0.67) | -0.26 (0.17) | 0.21 (0.16) | 0.63 (0.18) | 1.16 (0.25) | 2.11 (0.39) | 2.57 (0.48) |
  | R31 | 193 | 1.09 (0.22) | -3.70 (0.75) | -2.15 (0.41) | -0.97 (0.23) | 0.01 (0.15) | 0.89 (0.20) | 2.32 (0.42) |
  | R32 | 200 | 2.16 (0.26) | -0.32 (0.10) | 0.36 (0.09) | 1.07 (0.12) | 1.94 (0.19) | 2.56 (0.27) | 3.02 (0.36) |
  | R33 | 115 | 2.49 (0.56) | -1.58 (0.25) | -0.47 (0.13) | 0.52 (0.13) | 1.50 (0.20) | 2.71 (0.42) | – |
  | R34 | 96 | 1.96 (0.48) | 0.09 (0.14) | 1.08 (0.19) | 1.60 (0.25) | 1.98 (0.31) | 3.51 (0.70) | – |
  | R35 | 91 | 2.68 (0.77) | 0.06 (0.13) | 0.66 (0.14) | 1.08 (0.18) | 1.29 (0.21) | 2.25 (0.39) | – |
  | R36 | 66 | 2.22 (0.60) | -0.67 (0.21) | 0.32 (0.17) | 0.76 (0.19) | 0.96 (0.20) | 1.27 (0.23) | 2.22 (0.36) |
  | R37 | 21 | 7.63 (5.69) | -0.56 (0.18) | 0.23 (0.18) | 0.84 (0.22) | – | – | – |
  | R38 | 17 | 1.04 (0.57) | -2.24 (1.00) | -0.75 (0.51) | 0.74 (0.82) | 2.74 (1.63) | – | – |

- **Direction/comparison** *(read off printed values)*:
  - Number of thresholds per rater: **[CHANGED DIRECTION]**
    - R37 has three thresholds (b1–b3).
    - R17, R27 and R38 have four.
    - R01, R03, R06, R18, R25, R26, R33, R34 and R35 have five.
    - All others have six.
  - b1 ranges from -6.37 (R18, SE 2.88) to 0.23 (R06, SE 0.05). The next lowest b1 is -3.70 (R31, SE 0.75). **[CHANGED DIRECTION: it was R13]**
  - Positive b1 values: R06 0.23, R34 0.09 and R35 0.06. **[CHANGED DIRECTION: R06 is no longer the only positive b1]**
  - The largest SEs of a are R37 5.69, R26 1.84, R27 0.81, R35 0.77 and R30 0.67. **[CHANGED DIRECTION: R37 is now the largest]**
  - The second-highest a is R26 4.74. Below it come R06 3.26, R25 3.11, R27 2.88, R12 2.74, R30 2.70 and R35 2.68.
  - The second-lowest a is still R09 0.97 (0.15). Next are R38 1.04 and R31 1.09.
- **Caveats in data:**
  - The note on internal gaps is generic and names no rater. R27 is the only rater with an internal gap (F3.4).
  - R37 rests on 21 ratings and R38 on 17.

**F2.8–F2.10 Figures**
- `fig-grm-rater-discrimination-ci`: values as in F2.7. The median of a is **not printed**.
- `fig-grm-category-response-functions`: no numbers.
- `fig-grm-rater-information-ci` and `fig-grm-rater-information`: values are in N3 F3.17. The note still says wide intervals are "typically for raters with few ratings".

### Scores

**F2.11 Raw mean vs GRM score**
- **Finding:** Kendall's τ-b is 0.772 (1 rating), 0.813 (2) and 0.802 (3+). The reversed shares are 0.077, 0.068 and 0.092.
- **Linked object:** `tbl-raw-mean-vs-grm`, `fig-raw-mean-vs-theta`
- **Numbers (as printed):**

  | Ratings per product | Products | Kendall's τ-b | Share reversed | Mean θ̂ range at equal raw mean | Max θ̂ range at equal raw mean |
  |---|---|---|---|---|---|
  | 1 | 802 | 0.772 | 0.077 | 1.215 | 1.440 |
  | 2 | 1,631 | 0.813 | 0.068 | 1.511 | 2.080 |
  | 3+ | 1,410 | 0.802 | 0.092 | 0.646 | 1.833 |

- **Direction/comparison** *(read off printed values)*:
  - τ-b rises from 1 to 2 ratings and falls from 2 to 3+. **[CHANGED DIRECTION: it previously rose monotonically]**
  - The reversed share is highest at 3+ (0.092). **[CHANGED DIRECTION: it was highest at 1 rating]**
  - The largest maximum θ̂ range is still at 2 ratings (2.080).

**F2.12 Change of product ranking relative to the GRM**
- **Linked object:** `tbl-score-agreement`
- **Numbers (as printed):**

  | Model | Pearson r | Spearman ρ | Mean percentile shift | 95th pct of shift | Max shift | Share changing quintile | Share ≥ 2 quintiles |
  |---|---|---|---|---|---|---|---|
  | M1 | 0.977 | 0.978 | 0.042 | 0.130 | 0.408 | 0.195 | 0.004 |
  | M2 | 0.984 | 0.982 | 0.035 | 0.121 | 0.396 | 0.172 | 0.003 |
  | M3 | 0.996 | 0.996 | 0.017 | 0.051 | 0.220 | 0.086 | 0.000 |

- **Direction/comparison:** Agreement is highest for M3 and lowest for M1 on every column. *(read off printed values)*

---

## N3: Supplementary objects

**F3.1 Excluded raters** (`tbl-excluded-raters`): R20 13; R21 9; R28 7; R29 1; each "fewer than 15 ratings". **[CHANGED DIRECTION: R22 is no longer listed]**

**F3.2 Exclusion sensitivity refit** (`tbl-sensitivity-rater-exclusion`)
- n raters: Final data 34, All raters 37
- n ratings: 10,856 vs 10,885
- n products: 3,843 vs 3,844
- excluded raters: "R20;R21;R28;R29;R29 (one category, not estimable)"
- empirical marginal reliability: 0.70560 vs 0.70522
- model based marginal reliability: 0.97820 vs 0.97893
- comparisons over 3,843 common products:
  - theta pearson 0.99998; theta spearman 0.99998
  - theta mean abs diff 0.00112; theta max abs diff 0.15639
  - share products changing quintile 0.00104
- comparisons over 34 common raters: a max abs diff 0.50672; a pearson 0.99902
- **Caveats in data:** R29 is still listed twice, so 37 = 34 + R20, R21, R28.

**F3.3 Ratings per product (figure)** (`fig-design-ratings-per-product`): the counts are the same as in F1.2.

**F3.4 Category use per rater** (`tbl-category-usage`)
- **Finding:** Thirteen raters left at least one category unused. R27 is the only rater with an internal gap (True).
- **Rows unchanged from the previous file:** R01–R19 (except as noted), R23, R24, R25, R27 and R30. They are re-read and identical.
- **Changed and new rows** (counts for categories 1–7 | total | missing | internal gap):
  - R26: 26 51 42 31 13 5 0 | 168 | 7 | False
  - R22: 12 58 47 32 34 10 1 | 194 | – | False
  - R31: 5 17 33 40 37 40 21 | 193 | – | False
  - R32: 82 42 36 26 8 3 3 | 200 | – | False
  - R33: 0 9 29 37 26 12 2 | 115 | 1 | False
  - R34: 46 27 9 5 8 1 0 | 96 | 7 | False
  - R35: 45 19 10 4 10 3 0 | 91 | 7 | False
  - R36: 17 20 8 3 4 9 5 | 66 | – | False
  - R37: 10 5 4 2 0 0 0 | 21 | 5;6;7 | False
  - R38: 0 3 5 5 3 1 0 | 17 | 1;7 | False
- **Direction/comparison** *(read off printed values; the count 13 is printed in `tbl-design-summary`)*:
  - The raters with missing categories are R01, R03, R06, R17, R18, R25, R26, R27, R33, R34, R35, R37 and R38.
  - Category 7 is unused by 12 of them, all except R33. **[CHANGED DIRECTION: previously 8]**
  - Category 1 is unused by R33 and R38. This is new.

**F3.5 Convergence** (`tbl-grm-convergence`)
- Settings: EM; 61 quadrature points; Oakes SEs; tolerance 10⁻⁴
- Converged True after **964** iterations; information matrix positive definite True
- Fit: log-likelihood -16,046.012; 220 parameters; AIC 32,532.025; BIC 33,907.907; SABIC 33,208.849
- Data: 3,843 products; 10,856 ratings

**F3.6 Rater fit (GRM)** (`tbl-grm-rater-fit`). Each entry reads infit / outfit / S-X² p. All raters have 20 imputations.
- R01 0.743/0.713/0.432; R02 0.525/0.496/0.616; R03 0.769/0.762/0.438; R04 0.664/0.622/0.430; R05 0.637/0.600/0.482
- R06 0.588/0.447/0.574; R07 0.841/0.749/0.354; R08 0.621/0.607/0.426; R09 0.879/0.875/0.484; R10 0.631/0.610/0.403
- R11 0.891/0.848/0.544; R12 0.566/0.563/0.506; R13 0.850/0.852/0.514; R14 0.614/0.538/0.487; R15 0.789/0.708/0.605
- R16 0.830/0.821/0.562; R17 0.934/0.873/0.679; R18 0.982/0.972/0.599; R19 0.519/0.544/0.508; R22 0.851/0.847/0.561
- R23 0.884/0.871/0.617; R24 0.771/0.778/0.474; R25 0.752/0.735/0.494; R26 0.278/0.254/0.562; R27 0.687/0.687/0.602
- R30 0.851/0.677/0.529; R31 0.891/0.884/0.513; R32 0.875/0.793/0.532; R33 0.660/0.666/0.574; R34 0.737/0.663/0.484
- R35 0.641/0.459/0.741; R36 0.584/0.482/0.462; R37 0.390/0.202/0.437; R38 1.016/1.005/0.645

  S-X²/df values are in N3 and `results/supplement/rater_fit.csv`.
- **Direction/comparison** *(read off printed values)*:
  - Infit ranges from 0.278 (R26) to 1.016 (R38). Outfit ranges from 0.202 (R37) to 1.005 (R38). **[CHANGED DIRECTION: R38 is above 1 on both, so "all below 1" no longer holds; the minimum outfit is now R37]**
  - S-X² p ranges from 0.354 (R07) to 0.741 (R35). None is below .05.
  - No value is above 1.3.
  - † in `tbl-rater-overview`: R19, R33, R12, R10, R08, R02, R36, R04, R26, R05, R30, R37, R27, R14, R35, R34 and R06. That is 17 raters, all for values below 0.7; the count is **not printed**. **[CHANGED DIRECTION: R15 and R01 are no longer flagged]**
- **Caveats in data:** The note text is unchanged, including the hard-coded "about 2 ratings per product" and "About 90% of the cells are imputed".

**F3.7 Local dependence (Q3)** (`tbl-grm-q3-flagged`, stdout of `42f0ab09`)
- "Mean Q3 over 411 computable rater pairs: -0.182; pairs flagged (flag_q3): 37"
- Top 10 pairs (rater pair, shared products, Q3, Q3 minus mean); all are flagged True:
  - R02–R26 59 -0.819 -0.636
  - R02–R34 32 -0.672 -0.489
  - R04–R26 39 -0.653 -0.471
  - R08–R12 51 -0.608 -0.425
  - R09–R23 130 0.222 0.405
  - R02–R33 33 -0.584 -0.402
  - R03–R10 49 -0.565 -0.382
  - R13–R32 30 0.183 0.365
  - R17–R24 37 0.183 0.365
  - R10–R11 32 0.144 0.326
- **Direction/comparison:** Six of the listed deviations are negative and four positive (R09–R23, R13–R32, R17–R24, R10–R11). R02 appears in three pairs. **[CHANGED DIRECTION: previously eight negative and two positive, with R02 in five]** *(read off printed values)*

**F3.8 Global fit (C2)** (`tbl-grm-global-fit`): Computable False; 561 rater pairs; 90 without shared products. Note: "Not computable: 90 of 561 rater pairs share no products, so their bivariate moments and hence C2 are undefined."

**F3.9 Reliability overview** (`tbl-reliability-overview`)
- Krippendorff's alpha 0.386: 95% bootstrap CI [0.361, 0.407], 1,000 replications.
- Cronbach's alpha (pairwise) 0.963: 95% CI [0.937, 0.972] (bootstrap, 508 of 1,000 replications computable, approximate); 19 raters; removed: R37;R38;R26;R35;R36;R33;R34;R31;R22;R12;R19;R14;R02;R27;R17.
- Cronbach's alpha (crossed block) 0.785: [0.736, 0.823]; 3 raters, 270 products.
- GRM empirical 0.706: 95% CI [0.686, 0.719] (200 parameter draws).
- GRM at least 4 ratings (simulated) 0.833: 95% range [0.828, 0.837], 50 replications; 6,312 ratings added to 3,077 products.
- GRM model-based 0.978: 95% CI [0.975, 0.981].
- Median rel post 0.724 (first quartile 0.613, third quartile 0.814); IQR rel post 0.201.
- Marginal reliability of the other models: M1 0.969; M2 0.968; M3 0.974.

**F3.10 Top-up simulation** (`tbl-grm-reliability-min-ratings`)
- Actual design: 0 products topped up | 0 ratings added | 10,856 total | 0.703 [0.695, 0.710] | mean rel_post 0.704 | 50 replications.
- At least 4 ratings: 3,077 products topped up | 6,312 ratings added | 17,168 total | 0.833 [0.828, 0.837] | mean rel_post 0.833 | 50 replications.
- **Direction/comparison:** The observed 0.706 lies inside [0.695, 0.710]. *(read off printed values)*
- The verbatim assumptions in markdown `bad7fbeb` are unchanged.

**F3.11** `fig-grm-rel-post-by-n`: see F2.4.

**F3.12 Reliability with intervals** (`tbl-grm-reliability-ci`): empirical 0.706 (0.686–0.719); model based 0.978 (0.975–0.981). Draws 200; **Draws rejected 170** (previously 53).

**F3.13 Reliability summary** (`tbl-grm-reliability-summary`)
- Empirical marginal reliability 0.706. Model based: mirt 0.978; grid 0.978.
- var theta eap 0.706; mean psd squared 0.294.
- rel post: min 0.075, p10 0.509, q1 0.613, median 0.724, q3 0.814, p90 0.886, max 0.967, mean 0.706, iqr 0.201.
- Consistency: cor rel_post/rel_info 0.951; mean diff 0.013; max abs diff 0.353; products with abs diff > 0.1: 257.

**F3.14 Naive indices** (`tbl-naive-indices`)
- Pairwise Cronbach's alpha 0.963 [0.937, 0.972]; 19 raters; 1,950 products; 1,000 replications, 492 failed.
- Crossed-block alpha 0.785 [0.736, 0.823]; 3 raters; 270 products; 0 failed.
- Krippendorff's alpha 0.386 [0.361, 0.407]; 34 raters; 3,041 products; 0 failed.
- The 3,041 products match the "2 or more ratings" count in N1. *(read off)*
- The crossed-block rater IDs are **not printed**.
- Figures `fig-grm-rel-post-histogram`, `fig-grm-rel-post-by-theta`, `fig-grm-rel-consistency` and `fig-grm-panel-information` print no further numbers.

**F3.15 Projection and observed vs simulated** (`tbl-grm-reliability-projection`, `fig-grm-reliability-projection`, `tbl-grm-reliability-observed-vs-simulated`)

  | k | Products | Observed mean rel_post | Simulated [95% range] | Simulated mean rel_post |
  |---|---|---|---|---|
  | 1 | 802 | 0.516 | 0.516 [0.504, 0.527] | 0.515 |
  | 2 | 1,631 | 0.698 | 0.695 [0.682, 0.706] | 0.694 |
  | 3 | 644 | 0.763 | 0.779 [0.770, 0.788] | 0.779 |
  | 4 | 155 | 0.808 | 0.829 [0.821, 0.835] | 0.829 |
  | 5 | 107 | 0.850 | 0.860 [0.853, 0.864] | 0.860 |
  | 6 | 176 | 0.878 | 0.882 [0.878, 0.885] | 0.882 |
  | 7 | 145 | 0.893 | 0.898 [0.892, 0.901] | 0.898 |
  | 8 | 93 | 0.903 | 0.910 [0.906, 0.913] | 0.910 |
  | 9 | 44 | 0.918 | 0.919 [0.916, 0.923] | 0.920 |
  | 10 | 26 | 0.912 | 0.927 [0.924, 0.931] | 0.927 |
  | 11–14 | 11 / 5 / 3 / 1 | 0.923 / 0.937 / 0.937 / 0.956 | – | – |

- **Direction/comparison** *(read off printed values)*:
  - Simulated reliability rises at every k, and first reaches ≥ .80 at k = 4 (0.829).
  - The observed mean lies **inside** the simulated range at k = 1, 2, 7 and 9. **[CHANGED DIRECTION: k = 7 is now inside]**
  - It lies **below** the range at k = 3, 4, 5, 8 and 10.
  - At k = 6 the observed 0.878 equals the printed lower bound 0.878.
  - The observed mean is below the simulated point estimate at every k from 3 to 10. At k = 2 it is above it (0.698 against 0.695).

**F3.16 Rater overview** (`tbl-rater-overview`, sorted by M1 severity). Each entry reads Rater: n | mean | severity | a | share [95%] | infit/outfit | unused.
- R31: 193 | 4.51 | -1.32 | 1.09 | 0.7% [0.3, 1.4] | 0.89/0.88 | –
- R38: 17 | 3.65 | -1.13 | 1.04 | 0.6% [0.0, 2.1] | 1.02/1.00 | 1,7
- R19: 250 | 4.01 | -0.95 | 2.17 | 2.8% [1.2, 4.6] | 0.52/0.54 † | –
- R33: 115 | 4.08 | -0.95 | 2.49 | 3.3% [1.3, 5.3] | 0.66/0.67 † | 1
- R18: 55 | 3.84 | -0.80 | 0.65 | 0.3% [0.0, 0.7] | 0.98/0.97 | 7
- R24: 481 | 3.72 | -0.75 | 2.55 | 3.6% [2.3, 4.5] | 0.77/0.78 | –
- R13: 254 | 3.68 | -0.68 | 1.57 | 1.4% [0.7, 2.1] | 0.85/0.85 | –
- R09: 400 | 3.64 | -0.58 | 0.97 | 0.6% [0.3, 1.0] | 0.88/0.88 | –
- R23: 589 | 3.47 | -0.57 | 1.70 | 1.7% [1.2, 2.2] | 0.88/0.87 | –
- R15: 73 | 3.47 | -0.46 | 2.64 | 3.6% [1.5, 6.4] | 0.79/0.71 | –
- R12: 264 | 3.36 | -0.37 | 2.74 | 3.7% [2.0, 6.0] | 0.57/0.56 † | –
- R22: 194 | 3.27 | -0.31 | 1.45 | 1.2% [0.5, 2.1] | 0.85/0.85 | –
- R10: 383 | 3.00 | -0.24 | 2.57 | 3.4% [1.9, 4.9] | 0.63/0.61 † | –
- R16: 357 | 3.08 | -0.20 | 2.45 | 3.2% [2.2, 4.4] | 0.83/0.82 | –
- R25: 138 | 3.03 | -0.18 | 3.11 | 4.9% [2.4, 7.3] | 0.75/0.74 | 7
- R08: 522 | 3.00 | -0.13 | 2.08 | 2.5% [1.7, 3.6] | 0.62/0.61 † | –
- R02: 873 | 3.03 | -0.06 | 2.43 | 3.2% [1.9, 4.6] | 0.52/0.50 † | –
- R03: 720 | 2.75 | 0.02 | 1.84 | 1.9% [1.3, 2.7] | 0.77/0.76 | 7
- R36: 66 | 3.06 | 0.08 | 2.22 | 2.6% [0.6, 5.0] | 0.58/0.48 † | –
- R04: 620 | 2.82 | 0.14 | 1.86 | 1.9% [1.2, 2.8] | 0.66/0.62 † | –
- R26: 168 | 2.82 | 0.16 | 4.74 | 9.2% [1.2, 18.5] | 0.28/0.25 † | 7
- R05: 633 | 2.72 | 0.17 | 2.41 | 3.1% [2.0, 4.2] | 0.64/0.60 † | –
- R30: 47 | 2.64 | 0.26 | 2.70 | 3.4% [1.2, 6.6] | 0.85/0.68 † | –
- R07: 547 | 2.40 | 0.52 | 1.85 | 1.8% [1.2, 2.4] | 0.84/0.75 | –
- R11: 369 | 2.33 | 0.58 | 1.95 | 1.9% [1.2, 2.8] | 0.89/0.85 | –
- R32: 200 | 2.29 | 0.61 | 2.16 | 2.3% [1.3, 3.3] | 0.88/0.79 | –
- R37: 21 | 1.90 | 0.66 | 7.63 | 14.3% [2.0, 30.6] | 0.39/0.20 † | 5,6,7
- R17: 52 | 2.08 | 0.67 | 1.67 | 1.4% [0.2, 3.1] | 0.93/0.87 | 6,7
- R01: 1174 | 2.16 | 0.76 | 1.78 | 1.6% [1.1, 2.1] | 0.74/0.71 | 7
- R27: 47 | 2.06 | 0.79 | 2.88 | 3.5% [0.7, 7.1] | 0.69/0.69 † | 5,7
- R14: 327 | 2.22 | 0.82 | 2.08 | 2.1% [1.0, 3.2] | 0.61/0.54 † | –
- R35: 91 | 2.16 | 0.87 | 2.68 | 2.9% [0.5, 5.6] | 0.64/0.46 † | 7
- R34: 96 | 2.01 | 1.22 | 1.96 | 1.7% [0.5, 3.1] | 0.74/0.66 † | 7
- R06: 520 | 1.76 | 1.36 | 3.26 | 3.6% [1.7, 5.2] | 0.59/0.45 † | 7
- **Direction/comparison: places where the raw-mean order and the severity order disagree** *(read off printed values)*:
  - R31 has the highest raw mean and the lowest severity. R06 has the lowest raw mean and the highest severity.
  - R38 has a raw mean of 3.65 but the second-lowest severity, -1.13. That is more lenient than R19 (4.01; -0.95), R33 (4.08; -0.95) and R18 (3.84; -0.80).
  - R33 has a higher raw mean than R19 (4.08 against 4.01), but the same severity (-0.95).
  - R14 (2.22) still has a higher raw mean than R01 (2.16), R17 (2.08) and R27 (2.06), and a higher severity than each of them (0.82 against 0.76, 0.67 and 0.79). R14 is now the **fourth**-strictest rater, after R06 (1.36), R34 (1.22) and R35 (0.87). **[CHANGED DIRECTION: it was second after R06]**
  - R37 has the second-lowest raw mean (1.90) but a severity of 0.66, more lenient than R17, R01, R27, R14, R35, R34 and R06.
  - R09 (3.64) has a higher raw mean than R23 (3.47), with severities of -0.58 and -0.57.
  - R03 (2.75) has a lower raw mean than R26 and R04 (both 2.82), but a more lenient severity (0.02 against 0.16 and 0.14).
- **Caveats in data:** No row now prints 0.70 next to a †. The old R15/R01 display issue is gone, because their outfits are 0.708 and 0.713.

**F3.17 Rater information with intervals** (`tbl-grm-rater-information-ci`). Each entry reads information per rating [95%] | share [95%].
- R01 0.83 [0.64, 1.05] | 0.016 [0.011, 0.021]
- R02 1.61 [1.07, 2.12] | 0.032 [0.019, 0.046]
- R03 0.98 [0.73, 1.28] | 0.019 [0.013, 0.027]
- R04 0.98 [0.65, 1.29] | 0.019 [0.012, 0.028]
- R05 1.59 [1.10, 2.03] | 0.031 [0.020, 0.042]
- R06 1.85 [1.03, 2.64] | 0.036 [0.017, 0.052]
- R07 0.92 [0.68, 1.17] | 0.018 [0.012, 0.024]
- R08 1.26 [0.90, 1.82] | 0.025 [0.017, 0.036]
- R09 0.30 [0.15, 0.51] | 0.006 [0.003, 0.010]
- R10 1.72 [0.99, 2.52] | 0.034 [0.019, 0.049]
- R11 0.99 [0.68, 1.35] | 0.019 [0.012, 0.028]
- R12 1.91 [1.03, 3.02] | 0.037 [0.020, 0.060]
- R13 0.71 [0.38, 1.07] | 0.014 [0.007, 0.021]
- R14 1.06 [0.54, 1.77] | 0.021 [0.010, 0.032]
- R15 1.86 [0.84, 3.24] | 0.036 [0.015, 0.064]
- R16 1.65 [1.21, 2.16] | 0.032 [0.022, 0.044]
- R17 0.71 [0.12, 1.61] | 0.014 [0.002, 0.031]
- R18 0.13 [0.01, 0.37] | 0.003 [0.000, 0.007]
- R19 1.41 [0.66, 2.60] | 0.028 [0.012, 0.046]
- R22 0.63 [0.28, 1.03] | 0.012 [0.005, 0.021]
- R23 0.88 [0.68, 1.11] | 0.017 [0.012, 0.022]
- R24 1.85 [1.33, 2.37] | 0.036 [0.023, 0.045]
- R25 2.48 [1.41, 3.83] | 0.049 [0.024, 0.073]
- R26 4.69 [0.61, 10.27] | 0.092 [0.012, 0.185]
- R27 1.81 [0.37, 3.78] | 0.035 [0.007, 0.071]
- R30 1.75 [0.64, 3.54] | 0.034 [0.012, 0.066]
- R31 0.37 [0.16, 0.73] | 0.007 [0.003, 0.014]
- R32 1.18 [0.78, 1.70] | 0.023 [0.013, 0.033]
- R33 1.67 [0.75, 2.92] | 0.033 [0.013, 0.053]
- R34 0.85 [0.25, 1.57] | 0.017 [0.005, 0.031]
- R35 1.50 [0.30, 3.03] | 0.029 [0.005, 0.056]
- R36 1.32 [0.35, 2.48] | 0.026 [0.006, 0.050]
- R37 7.32 [0.92, 19.10] | 0.143 [0.020, 0.306]
- R38 0.33 [0.01, 1.18] | 0.006 [0.000, 0.021]
- **Direction/comparison** *(read off printed values)*:
  - Information ranges from 0.13 (R18) to 7.32 (R37). Shares range from 0.003 (R18) to 0.143 (R37). **[CHANGED DIRECTION: the maximum was R26]**
  - The widest intervals are R37's, then R26's, then R27's. **[CHANGED DIRECTION: the order was R26, R27, R30]**

**F3.18 Information summary** (`tbl-grm-information-summary`; abbreviated, full rows in N3 and `results/supplement/rater_information_summary.csv`)
- θ at maximum information is highest for R01 (2.850), R16 (2.550), R32 (2.450) and R06 (2.300), and lowest for R13 (-0.600). **[CHANGED DIRECTION: R32 is now third]**
- R06's share is 0.000 at θ = −2 and 0.067 at θ = 2.
- The largest shares at θ = −2 are R12 0.112, R10 0.095, R24 0.087 and R15 0.084. **[CHANGED DIRECTION: R10 is now second; it was R12, R24, R15]**
- The largest maximum information is R37 14.650. R26 has 5.918. *(read off)*
- `fig-grm-information-shares` prints no numbers.

**F3.19 LR tests** (`tbl-lr-tests`)
- M1 vs M2: χ² 1,051.996, df 147, df if all categories used 165, df equal False, p < .001.
- M2 vs M3: χ² 231.511, df 33, df if all categories used 33, df equal True, p < .001.
- The parameter counts are 40/187/220/220.

**F3.20 M3 discriminations** (`tbl-discrimination-m3`, `tbl-discrimination-summary`). Each entry is estimate (SE), in ascending order.
- R18 0.302 (0.138); R09 0.321 (0.055); R31 0.401 (0.098); R38 0.458 (0.308); R22 0.689 (0.147); R17 0.764 (0.260)
- R23 0.818 (0.076); R03 0.894 (0.106); R04 0.916 (0.132); R13 0.928 (0.157); R07 0.989 (0.107); R11 0.996 (0.133)
- R34 0.999 (0.315); R14 1.044 (0.232); R36 1.055 (0.394); R19 1.059 (0.278); R08 1.084 (0.159); R02 1.125 (0.177)
- R32 1.186 (0.189); R01 1.206 (0.101); R05 1.281 (0.159); R30 1.305 (0.458); R35 1.408 (0.586); R10 1.537 (0.287)
- R15 1.568 (0.403); R16 1.571 (0.182); R24 1.572 (0.164); R33 1.725 (0.530); R27 2.037 (0.734); R25 2.108 (0.412)
- R12 2.226 (0.496); R06 2.234 (0.394); R26 3.061 (1.249); R37 6.343 (4.925)
- Summary: min 0.302; q1 0.919; median 1.104; q3 1.570; max 6.343; ratio max min 21.034; sd 1.059.
- **Direction/comparison** *(read off printed values)*:
  - The three lowest are R18, R09 and R31. **[CHANGED DIRECTION: R17 was third and is now sixth]**
  - The two highest are R37 and R26. **[CHANGED DIRECTION: they were R26 and R12]**
  - The lowest (R18) and highest (R37) raters are the same in M3 and the GRM.

**F3.21 Unordered step parameters** (`tbl-threshold-order`)
- **M2:** 13 raters. Each entry gives steps, reversals and the step parameters.
  - R03 (5, 1; -0.90;-0.23;1.09;0.67;2.64)
  - R04 (6, 1; -0.56;0.57;0.67;0.53;2.21;3.83)
  - R05 (6, 1; -0.77;0.58;0.54;1.42;1.77;2.70)
  - R06 (5, 1; 0.87;1.22;1.58;2.86;2.38)
  - R11 (6, 1; -0.31;1.02;1.13;1.00;2.75;4.30)
  - R15 (6, 1; -2.25;0.36;0.38;0.19;1.36;3.27)
  - R17 (4, 2; 0.46;0.15;1.29;1.06)
  - R27 (4, 1; 0.25;0.88;0.47;3.03)
  - R30 (6, 2; 0.34;0.11;0.51;0.98;3.12;1.77)
  - R32 (6, 1; 0.23;0.34;1.00;2.27;2.55;2.19)
  - R34 (5, 2; 0.51;1.63;1.59;0.99;4.05)
  - R35 (5, 1; 0.69;0.98;1.63;0.16;2.72)
  - R36 (6, 2; -0.58;0.97;1.42;0.52;0.40;2.27)
- **M3:** 14 raters.
  - R03 (5, 1; -0.82;-0.21;1.16;0.60;2.68)
  - R04 (6, 1; -0.53;0.62;0.66;0.44;2.19;3.84)
  - R09 (6, 2; -0.42;-0.69;0.59;-0.03;1.08;3.62)
  - R11 (6, 1; -0.25;1.05;1.12;0.97;2.69;4.18)
  - R15 (6, 1; -1.87;0.18;0.35;0.32;1.19;2.80)
  - R17 (4, 2; 0.81;0.18;1.49;0.89)
  - R18 (5, 1; -7.48;-2.18;0.45;-0.73;5.16)
  - R22 (6, 1; -3.03;0.00;0.68;0.45;2.75;4.81)
  - R30 (6, 2; 0.22;0.16;0.54;0.95;2.64;1.74)
  - R31 (6, 1; -3.83;-2.15;-0.69;0.26;0.14;2.23)
  - R32 (6, 1; 0.17;0.35;0.95;2.04;2.29;2.04)
  - R34 (5, 2; 0.49;1.58;1.53;0.92;3.94)
  - R35 (5, 1; 0.47;0.84;1.38;0.40;2.35)
  - R36 (6, 2; -0.58;0.92;1.37;0.53;0.40;2.14)
- **Direction/comparison:** The counts 13 and 14 are *(read off printed values)*. **[CHANGED DIRECTION: previously 9 and 8; M3 now has more unordered raters than M2]**

**F3.22 M1 rater fit** (`tbl-rater-fit-m1`). Each entry reads infit/outfit.
- R01 0.514/0.530; R02 0.896/0.876; R03 0.690/0.686; R04 0.786/0.749; R05 0.768/0.732; R06 0.885/0.698
- R07 0.935/0.839; R08 0.624/0.626; R09 1.213/1.186; R10 0.472/0.450; R11 1.001/0.945; R12 0.276/0.293
- R13 0.460/0.463; R14 0.811/0.762; R15 0.803/0.750; R16 0.528/0.552; R17 1.340/1.164; R18 1.213/1.306
- R19 0.532/0.566; R22 0.682/0.654; R23 0.812/0.803; R24 0.595/0.598; R25 0.434/0.461; R26 0.367/0.379
- R27 0.756/0.728; R30 1.124/1.041; R31 0.958/0.954; R32 0.981/0.895; R33 0.377/0.387; R34 0.981/0.859
- R35 1.220/1.004; R36 1.156/1.055; R37 0.437/0.400; R38 0.912/0.870
- **Direction/comparison** *(read off printed values)*:
  - Infit is above 1 for R09, R11, R17, R18, R30, R35 and R36. Outfit is above 1 for R09, R17, R18, R30, R35 and R36. **[CHANGED DIRECTION: R35 and R36 are added]**
  - The highest infit is R17's (1.340) and the highest outfit R18's (1.306). These are the only values above 1.3.
  - The lowest infit and outfit are R12's (0.276/0.293). The next-lowest infits are R26 0.367 and R33 0.377.
  - R11 has infit 1.001 and outfit 0.945.

**F3.23 Correlations between model scores** (`tbl-theta-correlations`)
- Pearson: M1–M2 0.993; M1–M3 0.981; M1–GRM 0.977; M2–M3 0.988; M2–GRM 0.984; M3–GRM 0.996.
- Spearman: M1–M2 0.996; M1–M3 0.983; M1–GRM 0.978; M2–M3 0.987; M2–GRM 0.982; M3–GRM 0.996.
- The sirt default grid correlates 1.000 with M1.

**F3.24 Reliability per model** (`tbl-marginal-reliability-models`). Each entry reads latent variance / marginal reliability / marginal_rxx (mirt) / empirical reliability.
- M1 1.025 / 0.969 / – / 0.672
- M2 1.121 / 0.968 / – / 0.679
- M3 1.000 / 0.974 / 0.974 / 0.692
- GRM 1.000 / 0.978 / 0.978 / 0.706
- Empirical reliability increases M1 < M2 < M3 < GRM. *(read off)*

---

## Flags (notebook display issues that affect quoting)
1. R09's raw mean prints as 3.642 (`fb6df84b`), 3.643 (labelled table) and 3.64 (`tbl-rater-overview`).
2. `tbl-sensitivity-rater-exclusion` still lists R29 twice.
3. Precision differs between outputs: the N1 stdout prints 2.82 ratings per product, and the tables print 2.825. The median overlap of rater pairs now prints as an integer, "10".
4. Hard-coded note texts in N3 were not updated by the re-run. "about 2 ratings per product" and "About 90% of the cells are imputed" are printed text, not computed values. The mean is now 2.825.
5. The N0 duplicate listing is truncated. The R22 triple and the R14 conflict are visible only in the CSV.
6. The N0 markdown still refers to stale notebook names (`02a`–`02d`). It contains no numbers.
7. `tbl-grm-q3-flagged` lists 10 of the 37 flagged pairs.

## Not found
- The IDs of the 3 crossed-block raters.
- Which pseudonym the merged account maps to (R22 is stated only in the brief).
- M1 severity SEs other than those of R31 (0.067) and R06 (0.057).
- The median GRM a, and a GRM max/min ratio.
- The count of † raters (17 can be counted, but no count is printed).
- Pairwise AIC/BIC/SABIC differences between two models when neither is the best model on that criterion (for example BIC M3 − M2, AIC M2 − M3). Only differences to the best model are printed (cell `mfdelta01`, N2, one decimal); `tbl-lr-tests` (N3) prints χ², df, df if all categories used, df equal and p only.
- Simulated reliability for k > 10.
- Krippendorff's alpha by k.
- Per-rater non-recognition counts.
- The data-collection period.
- Rater background, rater pools and the allocation rule. Pool membership of R22 and R31–R38 is not in any notebook.
- Any significance test of reliability differences.
- The actual share of imputed S-X² cells (only the hard-coded "About 90%").
