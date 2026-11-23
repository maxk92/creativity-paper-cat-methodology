# Analysis handoff — planned additions, **separate from manuscript rewriting**

**Purpose:** strengthen the JCB manuscript's empirically testable Route-B claim—ratings-per-action benchmarks for dynamic, embodied football creativity—while examining the narrower Route-A question of when rater-adjusting models change conclusions. **DO NOT RUN THESE IN THE CURRENT WRITING PASS.** The current `manuscript.qmd` is the specification for source data, sample exclusions, fitted models, scoring definitions and existing results. Execute later against the underlying rating data and analysis notebooks.

**Explicit exclusion:** **Do not propose or implement a G-study, D-study, or new generalizability-theory analysis.** The manuscript may still discuss previously published G-theory evidence for context; no new empirical G-theory work is in scope.

## Ground truth to reproduce first

- Data: 3,841 actions; 9,831 usable 1–7 ordinal ratings; 25 raters; mean 2.559 ratings/action; 857 singly rated; 2,227 doubly rated; connected but sparse rating graph.
- Current fits: M1 rating-scale many-facet Rasch (`sirt`), M2 rater-specific thresholds/equal discrimination, M3 generalized partial credit, and GRM (`mirt`). M1–M2–M3 are the approximate adjacent-category nested ladder; GRM is nonnested relative to that ladder.
- Current JRT observed reliability: empirical marginal **.695** [ .673, .711 ]; conditional mean `rel_post` for k=1/2/3/4: **.526/.703/.770/.815**; full-panel **.970** hypothetical.
- Current model-based k projection: **.526/.702/.785/.832** for k=1/2/3/4; first mean simulated marginal reliability exceeding .80 at **k=4**. The simulation holds model parameters fixed and draws `theta ~ N(0,1)`. The top-up design yields **.837** with 7,098 additional ratings.
- Agreement indices: ordinal Krippendorff alpha .402; 18-rater pairwise Cronbach alpha .959 from sparse pairwise covariance estimates, with unstable CI computation. **Do not treat this value as a conventional complete 18-rater panel coefficient.**
- Existing rank analyses: model-vs-model high rank correlation; raw mean versus GRM ranking is a *different* comparison with substantial ties.

First replicate all numbers exactly (within floating-point tolerance), log package/software versions and preserve random seed and reproducible configuration. Do not adjust or clean underlying data without a separate decision log. Prefer saved intermediate analysis tables and figures that can be embedded back into the Quarto paper.

## Priorities at a glance

| Priority | Study | Key decision answered | Manuscript section once available |
|---|---|---|---|
| **P1** | A. Matched-design reliability/precision trajectories | Do classical aggregate consistency and JRT action-score precision tell different stories at *the same k and assignment*? | Introduction measurement distinctions; Results RQ1; Discussion RQ1 |
| **P1** | B. Held-out prediction of unseen ratings | Does GRM adjustment demonstrably improve predictive performance over simpler methods? | Results RQ3; Discussion RQ3/limitations |
| **P1** | C. Model-robustness of ratings-per-action benchmark | Does k=4 depend on GRM versus constrained model assumptions? | Results RQ1/RQ3; discussion/design advice |
| **P2** | D. Parameter-uncertainty-aware simulations | How uncertain is the recommended k after estimating heterogeneous rater effects? | Results RQ1; limitations |
| **P2** | E. Connectedness and common-anchor design sensitivity | Does a common rated anchor set improve model recovery versus random sparse allocation? | Practical design implications |
| **P3** | F. Descriptive assignment and missingness diagnostics | Are observed by-k comparisons distorted by workload, selection or missing ratings? | Methods/limitations, with some Results |
| **P3** | G. Score-difference harmonization | Are descriptive score shifts across raw, M1/M2/M3/GRM comparably summarized? | Results RQ3 |

The first **three** are the highest-value additions for the chosen journal; prioritize them over an overly large simulation grid. Do not alter the main findings if a later sensitivity analysis disagrees with the initial interpretation—report the disagreement.

## A. Matched-design trajectories: reliability is estimand-specific

### Research question

At each **k independent ratings/action** (e.g. k=1...10), how do the uncertainty of individual action scores, reproducibility/consistency of the *k-rater aggregate*, and recovery of action ordering vary when evaluated **under the same assignment mechanism and underlying product population**?

### Suggested implementation

1. Use the existing fitted data-generating GRM to simulate a common latent action set with independent ratings from randomly sampled distinct judges at each k. Use the **same generated action theta draws and reproducible seeds** across k/measurement rules where feasible; explicitly separate rater availability and assignment from rater properties.
2. Score the same simulated rating matrix by (a) unweighted mean ordinal rating, (b) constrained rater model(s), (c) GRM EAP. Put all metrics on clearly labelled panels sharing the **number of ratings/action axis**; do not combine incompatible units or label them all “reliability.”
3. Within the simulated design calculate **(i)** actual-vs-estimated latent correlation (and its square if explicitly relevant), **(ii)** continuous score RMSE/MAE after a declared monotonic/linear calibration to the theta scale, **(iii)** empirical marginal EAP-score reliability and mean posterior SD for models where defined, **(iv)** rank recovery (Spearman, Kendall and top-decile overlap) relative to *known simulated theta*, **(v)** classical single-rating agreement/average-score consistency **only where the statistic's estimator is legitimate for that simulated arrangement**. For the latter, use appropriate complete artificial panels at fixed k and clearly specify the rater sampling model. Do not equate Cronbach alpha with product-level posterior reliability or extrapolate an unstable pairwise-covariance alpha from the original sparse matrix.
4. Add 95% Monte Carlo uncertainty intervals across repetitions; at least several hundred repetitions for central comparisons if computationally feasible, and enough simulated actions that Monte Carlo error can be assessed. Report denominators, pairwise ties, and whether a statistic is single-measures or average-measures. Where performance is measured against simulated theta, mark it as **model-conditional recovery**, not validation against real-world creative quality.
5. Plot at most three or four clearly distinct panels, with a supplementary comparison table for k=1,2,3,4,5,8,10. Add study-specific rating costs (total simulated ratings = number actions × k) to expose cost–precision tradeoffs.

### Interpretation guardrail

This may show “classical versus JRT recommendations differ,” but only if the **targets really differ** or their metrics can be compared at matched conditions. The original .959 pairwise alpha and .695 actual-score reliability come from **different effective designs and estimands**; don't present their raw contrast alone as a controlled head-to-head experiment. The canonical manuscript claim is *estimand clarity*, not that one statistic is mathematically wrong.

## B. Held-out predictive comparison: raw mean versus adjusted models

### Research question

Do rater-specific threshold/discrimination models predict **unseen ordinal creativity ratings** better than simple scoring, and are any gains consequential for sparsely rated actions?

### Design

1. Specify **out-of-sample** target: an ordinal response from an independently assigned rater on an action with one or more retained ratings. Restrict test observations to actions with sufficient ratings to allow a nonempty training set after holdout; present that subset's representativeness, since most actions have k≤2.
2. Use rating-level folds stratified by rater/product coverage, preserving connectivity where required. **Avoid leakage:** estimate rater parameters using training folds only; the held-out rating cannot influence the target's EAP estimate; any calibration for a raw mean or constrained model must be fit on training only. Consider a second split holding out *actions* to test generalization of rater calibration separately, with cautious treatment of latent-score estimation for entirely unseen actions.
3. Define fair predictors: (a) unweighted mean mapped to ordinal predictive probabilities using an *explicit fitted calibration* on training data, (b) M1, (c) M2, (d) M3, (e) GRM. If full refits of all models are infeasible, use cross-fitted/frozen rater parameters estimated on a **disjoint calibration block** and disclose it. A raw average on a 1–7 scale is **not itself an ordinal predictive distribution**; never compare its squared error on raw scores with GRM log loss on category probabilities.
4. Report proper **ordinal predictive scores**, e.g. negative log likelihood/log score and ordinal Ranked Probability Score (RPS), supplemented by mean absolute category error, calibration plots, and rank outcomes where meaningful. Assess paired uncertainty by bootstrap over products **and/or raters** with clustering appropriate to the fold structure. Declare primary metric before looking at outcomes.
5. Stratify, if sample size permits, by (i) number of remaining ratings/action, (ii) rater severity/discrimination, (iii) panel overlap, and (iv) high- versus low-creativity model location. Label subgroup comparisons exploratory.

### Critical boundary

A gain under cross-validated held-out prediction justifies a **predictive** claim under the tested split; it does not prove more accurate true creativity judgments. If simple averaging performs just as well, emphasize that flexible JRT remains descriptively informative but its **incremental predictive utility is limited under these data**—a publishable boundary condition given Pellegrino et al. (2025).

## C. Stability of k recommendation across fitted models

### Research question

Is the “about four ratings/action for mean marginal reliability ≥.80” a robust recommendation under reasonable alternative rater models, or an artifact of the chosen GRM?

### Implementation

- Recreate the **same** synthetic k=1...10 assignment regimes under each of M1, M2, M3 and GRM. Use separate **model-as-generating** conditions and **model-as-scoring** conditions when feasible; explicitly distinguish on-model simulations from model-misspecified scoring. For example, GRM-generated data scored by all four approaches show robustness under a plausible heterogeneous generating process.
- Put each model on a **commensurable scale** when calculating reliability and latent recovery; do not directly compare raw theta variances if one model estimates latent variance and another fixes it.
- For each model report the **entire continuous k curve**, first k reaching ≥.70, ≥.80 and ≥.90 **for the specified score reliability** (if any; otherwise “not attained by k=10”), and confidence/simulation intervals. **Do not infer statistical significance** from model-selection AIC/BIC.
- Report the fraction of replications in which k=4 suffices, and the degree to which preferred k varies with assignment and model choice. A single “minimum k” without its uncertainty is insufficient.
- Overlay fit evidence from current paper: LR/AIC favour flexibility, BIC does not; quantify whether design decisions change even if score rankings remain near-identical.

### Interpretation

If 4 is stable: “the benchmark is relatively insensitive to these model specifications **within this particular simulated ecology**,” not a universal four-judge rule. If not stable: elevate **model-dependent design recommendations** as a new main finding. Do not decide model validity from thresholds ordered by construction in GRM or from individual fit flags alone.

## D. Include uncertainty in the rater parameters

### Problem

The manuscript currently draws ratings using fixed estimated GRM parameters, and some individual `a`/`b` estimates (notably R18, R26, R27, R30) are unstable. The reported simulation intervals reflect **Monte Carlo variability conditional on fitted parameters**, not uncertainty of the model fit.

### Preferred routes (choose feasible)

1. **Parametric bootstrap with re-estimation:** simulate a study-scale dataset from fitted parameters **under a realistic connected assignment**, refit the model, then project k ratings/action using each fitted parameter set. Re-estimation accounts for finite sample and parameter covariance (most rigorous, computationally heavy).
2. **Asymptotic parameter-draw sensitivity:** leverage the manuscript's current Oakes-covariance draws and valid-parameter constraints; propagate them into k projections. Disclose rejection rate (53 parameter draws were rejected in the existing uncertainty process), potential truncation/selection bias, and results conditional on valid parameter draws. This is **not equivalent to full bootstrap re-estimation**.

For each, report median projected k, a credible/uncertainty range for k, the probability of mean reliability≥.80 at each k, and whether the original k=4 conclusion is robust. Clearly distinguish parameter uncertainty from simulation variability and from uncertainty about model choice or missingness assumptions.

## E. Test rating-network/anchor-set design ideas **in simulation**

### Question

Under the same total number of ratings, does assigning all raters a **common calibration/anchor block** improve parameter recovery and score prediction compared with completely random sparse connected allocation?

### Design

- **Simulate new datasets and refit the rater model**: simply computing EAP with *fixed known rater parameters* cannot test improved **calibration of the parameters**, which is the reason to recommend anchors.
- Compare (i) random sparse design with existing-like rater workloads, (ii) deliberate anchor/calibration block plus individual assignments, and (iii) connected balanced-incomplete-block type assignment if feasible. Control total rating budget, distribution of ratings/action, rater workload, number of unique actions, and latent distribution.
- Vary anchor size across feasible values (not just a single arbitrary number), anchor composition across creativity distribution, and heterogeneity of severity/discrimination. Refit by design and compare (a) network connectedness, (b) rater-parameter RMSE and SE coverage, (c) theta recovery, (d) predictive log score.
- Record computational failure, nonidentification and singularity/convergence. If budgets force tradeoffs, plot calibration gains against lost individual-action coverage.

**Wording after analysis:** “A common anchor set improved X in the simulated designs considered” **only if shown**. Current manuscript's common-set recommendation is theoretical/methodological, not experimentally verified by the original dataset.

## F. Audit allocation, product coverage and missingness

The `.qmd` still contains FILL IN items about how k arises, the second rater pool, non-recognition and rating assignment. Resolve from actual logs/app/database if possible, *before* causal interpretations:

- Cross-tabulate k/action by rater pool, match/competition, action type if available, video recognition/non-recognition and rater workload. Was high k due to a second pool, action selection, overlaps or random allocation? Is “number of ratings independent of creativity” defensible?
- Report **1,432 “action not recognised” rows** as a mechanism worth characterizing: per-rater and per-action shares, action content and clip features, if recorded. A removed non-recognized attempt is not an observed valid creativity rating and might be informative missingness.
- Analyze network graph: 25 raters, 3,841 products, connectivity yes, 23 rater pairs no shared products, median overlap 22.5; report degree and overlap distributions, weakest bridges, and influence of highly connected raters.
- Compare simulated equal-probability rater allocation with **workload-weighted selection** from actual rating counts, holding total k fixed. This is a *sensitivity*, not a substitute for random assignment in causal statements.
- If domain-expertise covariates absent, state explicitly that novice/expert effects **cannot** be tested.

## G. Harmonize descriptive consequences of model choice

Existing results compare **raw mean versus GRM** via Kendall τ-b within k groups, while comparing **M1/M2/M3 versus GRM** using Spearman/Pearson across all products. These are not directly interchangeable.

On the same eligible action subsets and k categories, report raw mean, M1, M2, M3 and GRM with: within-group Kendall τ-b, within-group Spearman ρ (with tie handling declared), pairwise inversion among different raw scores, median/95th-percentile rank displacement, top-10% and quintile reclassification, plus 95% intervals by action bootstrap. The goal is **comparability**, not to create a “gold standard.” Also examine whether action type, k and rating-scale extremes predict ranking changes. Always separate action-score rankings from *validation of creative quality*.

## Outputs to deliver **when analyses are performed**

1. Reproducible R/Python scripts or notebooks with package versions, seeds, dataset hashes, estimator choices, CI algorithms, diagnostics and convergence log.
2. A compact `new_analyses_results.md` with **exact values**, estimand definitions, uncertainties and limitations, plus up to three key figures/tables and their Quarto embed references.
3. A table mapping each new analysis to existing RQ1–RQ3 and to exact paragraphs in `01_manuscript_revision_instructions_JCB.md` (including which `[ANALYSIS PENDING: ...]` markers can now be replaced).
4. A decision note: does the four-rating benchmark remain? Do flexible models outperform constrained models/raw averages **predictively**? Is the anchor recommendation supported? Is the result conditional on workload and missingness?
5. Preserve **unfavourable/null results**; do not select analyses because they support a preferred narrative. Where possible preregister/declare new secondary outcomes prior to running them; otherwise clearly label exploratory post hoc analyses.

## References informing these new analyses

For complete bibliographic citations, DOIs, provenance and contributions, see the **full reference list at the end of `01_manuscript_revision_instructions_JCB.md`**. In particular: **Forthmann, Goecke & Beaty (2025)** for response-level JRT design simulation; **Pellegrino, Saretzki & Benedek (2025)** for marginal gains from IRT adjustment in DT; **Primi et al. (2019)** for adjustment in incomplete linked designs; **Myszkowski & Storme (2019)** for rater-specific score precision; **Long & Wang (2022)** for the broader subjective-assessment landscape. Literature about G-theory may be cited for framing but **do not run a new G-study**.
