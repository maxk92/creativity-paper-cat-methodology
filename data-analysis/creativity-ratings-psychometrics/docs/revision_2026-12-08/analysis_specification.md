# Analytical and reporting specification — football creativity ratings

**Version:** 2026-12-08, coordinated manuscript/code revision.  
**Manuscript baseline:** `manuscript_method_stage2_decisions_updated.qmd` (authoritative).  
**Analysis baseline:** `jrt.zip`, `creativity-ratings-psychometrics/`, completed 8 December run (`results/logs/run_20261208_095800.log`).

This is an editorial/analytical specification for an exploratory study, not a prospective preregistration. The author approved the simplification in the preceding conversation. Reporting decisions below supersede the older reporting split in README.md, AUDIT.md and ANALYSIS_TODO.md. Preserve historical analyses, raw outputs, scripts and freezes. Do not delete code or outputs. No unperformed analysis should be reported as completed. Technical corrections and pending checks are documented in the companion audit and implementation instructions.

## Primary questions and hierarchy

- **RQ1:** Reliability of obtained product scores, and the number of ratings needed to meet a stated marginal reliability target. Distinguish single-rating agreement, aggregate consistency, obtained-score reliability, hypothetical full-panel reference and conditional score uncertainty. Posterior SD is a useful downstream property, not an additional reliability endpoint.
- **RQ2:** Rater differences in severity, category use, discrimination and average information, including uncertainty. Do not interpret informativeness as validity, expertise or rater quality.
- **RQ3:** Model constraints, comparative fit and consequences for product ordering. Distinguish fit from scoring agreement, and neither from predictive validity. No claim that the GRM is required or more accurate.

## Reporting decisions

| Analysis/output | Main paper | Supplement | Retain computation and historical results |
|---|---|---|---|
| Sample, connectivity and degree distributions | Compact design summary | Cleaning, exclusion, overlap, distributions | Yes |
| GRM empirical marginal reliability | Primary estimate and conditional interval | Estimation details | Yes |
| Ordinal Krippendorff alpha | Primary agreement reference, with fresh bootstrap when available | Bootstrap details | Yes |
| Full-panel model-based marginal reliability | Reference only, not observed-panel reliability | Grid check and conditional interval detail | Yes |
| Crossed-block Cronbach alpha | No numerical headline | Estimate, interval, 3 raters/270 products, selection rule | Yes |
| Pairwise Cronbach alpha | No | No estimate/interval table; short transparency note why not reported | Yes; mark archival/unreported |
| Posterior SD and rel_post | Brief description and one summary, not an RQ1 co-primary endpoint | Distribution/boxplot by count, optional by-theta plot, table of count, PSD and rel_post | Yes |
| rel_info at product EAP and rel_info-vs-rel_post comparison | No | No | Yes; mark archival/unreported |
| Rating-count projection | Core plot, mean marginal reliability and target | Full k table; optional true-score squared correlation for methodological comparison | Yes |
| Observed-vs-simulated overlay/table | No | No; replace with separate observed precision and projected reliability outputs | Yes; mark archival/unreported |
| Top-up simulation | One short result/illustration | Full actual and augmented design results, assumptions | Yes |
| Severity from M1 | Main figure or concise range | Full parameters, SEs and raw means | Yes |
| Category use | Main category-use plot and brief description | Detailed observed counts/thresholds/category-response curves | Yes |
| GRM discrimination | Main interval plot and concise summary | Full parameter table | Yes |
| Average rater information | Main interval plot/summary | Full information table, conditional functions | Yes |
| Pointwise information shares | No | Detailed information shares at theta=-2,-1,0,1,2 and plot | Yes |
| Descriptive response tendencies/entropy | Main category-use plot; no redundant range listing | Descriptive table incl. unnormalised natural-log entropy | Yes |
| Four model fits | AIC/BIC, log likelihood, parameter count; PCM–GPCM LR test conditional on verified regularity | SABIC, full fit table, M1–M2 comparison flagged exploratory/non-nested on differing supports | Yes |
| Score comparisons | Common within-count Kendall tau-b and strict reversal proportion for raw/M1/M2/M3 versus GRM; keep raw-vs-GRM illustration if useful | Legacy correlations, percentile/quintile metrics, full sample comparisons, within-raw-mean ranges | Yes |
| Model-specific empirical reliability | Not a second central outcome | Comparison table, descriptive only | Yes |
| Model adequacy | Brief transparent summary of convergence, diagnostics and limitations | Full observed mean-square, Q3, C2 and exploratory imputed S-X2 diagnostics | Yes |
| Parameter uncertainty | Primary conditional intervals, rejection rate and qualification | Technical draw diagnostics and information intervals | Yes |
| Rater-exclusion sensitivity | One sentence | Detailed table | Yes |
| Numerical-integration sensitivity | No numerical headline | Detailed comparison/check | Yes |
| Additional exploratory notebooks 04, 05 and legacy outputs | No | No unless explicitly approved | Yes |

## Definitions for the reporting pipeline

1. Primary score reliability: sample variance of EAP scores divided by that variance plus mean posterior variance. The sample variance uses n−1. Full-panel reference is the information-based model estimate from `marginal_rxx` (grid check uses I/(1+I)); not an observed score reliability or an exact posterior variance calculation by definition. Report the two as different estimands.
2. Conditional precision: product PSD, optionally `rel_post = 1 - PSD^2` under the unit-variance GRM prior. The latter is a relative posterior variance reduction, not a classical single-product reliability. Do not clip negative values or equate to simulated marginal reliability. Keep downstream score file and its identifiers intact.
3. Projection: 50 replicates × 2,000 products per k=1…10, theta ~ N(0,1), uniformly sample distinct raters, generate and score under fixed fitted GRM parameters. Band = empirical .025/.975 quantiles of replicate reliability, not a confidence interval for the estimated population threshold. Target .80 applies to mean simulated marginal reliability, not every product, every replication, or all future pools. Report minimum k meeting target. Top-up retains assignments, generates all responses anew, and adds distinct raters to reach at least four. It is not a forecast conditional on the actual ratings.
4. Comparison: same product set and groups by original observed rating count (1, 2, 3+), same reference GRM. For each alternative (raw mean, M1, M2, M3), report Kendall tau-b, strict reversal proportion among pairs untied in alternative score; count GRM ties separately (not reversals). Supplement counts for denominator, ties and all-sample summaries. All groups must contain exactly the same products for every method. Report model-score agreement, not accuracy. Keep current Spearman/Pearson etc as legacy supplementary outputs. The shared metric requires a local code addition; draft currently uses the existing raw comparison and model-wide Spearman as interim values, explicitly not compared directly.
5. AIC/BIC: verify common marginal likelihood definition and effective parameter count; M1's full category support vs mirt's compressed observed categories matters, not just quadrature. Do not interpret an M1–M2 chi-square as a formal confirmatory test; present descriptive fit evidence with a caveat until a common-support sensitivity is established. GRM is not nested in adjacent-category models. Model selection was post-comparison. No model selection based solely on AIC or BIC.
6. Intervals: report conditional draws for GRM-derived estimates, not unconditional confidence intervals. Existing full-panel point estimate and grid-based interval differ trivially but align method for final output (use grid estimate+interval, label package check). No stale alpha bootstrap; use missing if skipped. Maintain uncertainty and diagnostic output even when not shown in the main text.

## Data and scope guardrails

The new freeze is 13,412 raw rows, 11,868 cleaned rows, 45 contributors after cleaning, 11,837 final ratings, 3,843 products, 40 raters. Five raters with <15 ratings excluded; one product lost all ratings. No manual exclusion. The allocation target and top-up were adapted after preliminary results; the final study is exploratory. The archive is not the original sampling/video/application repository; exact selection, offsets, scale instructions and recruitment demographics remain to be verified separately. Do not treat exploratory notebooks about football player/team scoring as evidence in the manuscript. Freeze the final run and record input checksums, code version and software versions, then update all hardcoded values or use generated manuscript variables.
