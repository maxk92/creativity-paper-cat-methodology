# Manuscript revision brief — Route B, with a limited JRT contribution

**Primary target:** *The Journal of Creative Behavior* (JCB)  
**Source to revise:** `manuscript.qmd` (Quarto/Markdown), not a blank manuscript  
**Companion files:** `02_additional_analyses_plan.md`, `03_proposed_abstract.md`, `04_journal_fit_and_titles.md`  
**Status:** editorial instructions; **do not perform additional analyses in this pass**.

## 1. Instructions to the local AI editor

Read the **entire current `manuscript.qmd`**, especially Introduction, Method, Results, Discussion and the Supplementary Material. Work on a *copy*; use the current Quarto source as the factual authority for what was done and found. Keep the Quarto structure, cross-references (`@fig-*`, `@tbl-*`), citation-key syntax (`[@key]` and `@key`), and all `{{< embed ... >}}` directives intact. Do not alter numerical findings, model specifications, analysis choices, definitions, original source content, or existing open `[FILL IN: ...]` issues without directly checking the source or code. Return (a) an edited `.qmd`, (b) a concise change log mapped to original headings, and (c) a list of new/changed bibliography entries and unresolved verification issues. Do not turn a literature or strategic suggestion into an invented result. Maintain precise, readable psychological-journal English, with no inflated novelty statements.

**Editorial strategy:** Approximately **75–85% Route B**, **15–25% a narrowed Route A**. Lead with *the psychometric measurement-design problem for dynamic, embodied creative actions*; use JRT as the analytic solution, not the primary novelty. Position football as an important substantive class of creative products, **not** an interchangeable convenience sample. JCB readers should leave with a claim about measurement of creative behaviour, not a claim about football performance alone.

### One-sentence article thesis

> The number of independent ratings needed to measure a creative product is conditional on the product class, rater population, scale, rating design and, crucially, the definition of reliability; dynamic, situated football actions provide a substantively informative setting in which conventional agreement, reliability of a hypothetical complete panel and precision of actually obtained latent product scores diverge.

### The gap, stated defensibly

> Although subjective creativity judgments have been used in verbal and nonverbal domains—including music, drawings, dance and sport—empirical ratings-per-product design benchmarks have been developed chiefly for verbal ideation and other relatively static products. Dynamic, embodied actions unfolding in interactive settings have rarely been psychometrically calibrated at the level of **individual actions**, particularly in sparse rating designs that account for differences in rater severity, category use and discrimination.

The contribution is **not** (i) the first CAT in sport, (ii) the first CAT for nonverbal material, (iii) the first JRT application to creativity, or (iv) the first JRT study of rater-number design. Prior work rules out all four broad claims. The more specific, qualified novelty is an empirical JRT-based calibration of creativity judgments about individual **football actions** under an incomplete, connected design, with the assumption of priority restricted to *“to our knowledge”* and the extent actually documented.

## 2. Empirical anchor: facts in the current manuscript that must survive editing

Source: `manuscript.qmd`, YAML abstract; `# Method`, `# Results`, `# Discussion`. These are **manuscript-derived**, not external research.

| Component | Verified content of current draft | Interpretation/caution |
|---|---|---|
| Study design | 25 raters, **9,831 ratings**, **3,841 actions**, 7-point scale; incomplete connected network; median two ratings/action; **857 actions singly rated** | Say **ratings per action**, not total number of judges; no action was rated by the full 25-person panel. |
| Actual-score reliability | GRM empirical marginal reliability **.695**, interval **[.673, .711]** | Reliability of the scores *actually obtained*, conditional on the model and stated estimation assumptions. |
| Counterfactual full panel | GRM model-based full-panel reliability **.970** **[.966, .973]** | Hypothetical all-raters-per-action design, **not observed**. |
| Conventional indices | Krippendorff ordinal alpha **.402** **[.375, .427]** (25 raters, 2,984 multi-rated products); pairwise-covariance Cronbach alpha **.959** **[.931, .970]** (18 usable raters, 1,948 products); fully crossed block alpha **.785** (3 raters, 270 products) | Do not treat the pairwise alpha as a conventional complete-panel estimate: 487/1,000 bootstrap replicates were noncomputable, so its interval is approximate, potentially biased. These indices concern different objects/data subsets. |
| Observed conditional reliability | Product-level mean `rel_post` **.526** for 1 rating (n=857), **.703** for 2 (n=2,227), **.770** for 3 (n=73), **.815** for 4 (n=93) | Observational by *actual* number of ratings; `rel_post = 1 - PSD²` assumes the unit normal prior and is partly prior-driven at low k. Not identical to simulated empirical marginal reliability. |
| Model-based projection | For k=1 to 10 independent ratings/action: simulated reliability **.526, .702, .785, .832** at k=1,2,3,4, respectively; first average k reaching .80 was **4**; k=10: **.928** | Based on simulated normal latent actions, random raters, *fixed fitted rater parameters* and 50 replications; not an observed universal requirement. |
| Model-based top-up | Actual assignment simulated: **.691**; design topped up to **at least 4** ratings/action: **.837**, needing **7,098 added ratings** (total **16,929**) | This is a *simulation* with generated ratings, not observed extra ratings. |
| Rater effects | M1 severity span **2.388 logits**; variation in category usage, GRM thresholds, discrimination and information; some parameters poorly estimated | Do not equate rater information with expertise or overall rater quality. |
| Model comparison | LR tests and AIC favour relaxing shared-category and equal-discrimination constraints (both LR *p* < .001), **BIC prefers more constrained models**; GRM vs M1 ΔBIC = **0.416**; score rank correlations with GRM **ρ=.980–.997** | Report **evidence disagreement**, not “flexible models unequivocally superior/necessary”. M1–M2 LR test approximate (different software and an internal category gap). |
| Raw versus adjusted score | With 1 rating/action Kendall **τ-b=.773**, and **7.6%** of comparable product pairs are reversed; for 2 ratings τ-b=.818 and 6.6% reversed; for ≥3 τ-b=.861 and 6.5% reversed | These are **descriptive, not predictive validity** comparisons; ties and differing group definitions matter. |

**High-priority accuracy flags already present in `manuscript.qmd`:**

- Under Discussion/Limitations the draft says “no confidence intervals exist for the agreement statistics”; this conflicts with the *reported* Krippendorff and Cronbach alpha intervals in Results. **Reconcile accurately**: the manuscript reports intervals, but the pairwise Cronbach interval is approximate and the rater-response-style quantities have no intervals.
- The manuscript calls the study “CAT-style,” not unqualified CAT, because judges received a supplied definition, the rating was incomplete, and domain expertise was not established. **Keep that qualification prominent**, especially in title/abstract/method and limitations where appropriate.
- Several `[FILL IN: ... FI-*]` annotations are unresolved, including participant backgrounds, rating assignment, ethics, and reference checks. Do not silently resolve them or falsely claim definitive expert judging; retain or flag them in the change log.
- The real-data counts and reliability types differ between subsets and between observed versus simulated analyses. Do not collapse them into one “reliability” or “agreement” number.

## 3. Exact Introduction revision plan (edit by existing section)

### 3.1 Opening two paragraphs (currently `# Introduction`)

**Present text begins** with WEF/PISA/sport importance and moves through person/process/press/product to CAT. **Retain the creativity definition, the product focus, CAT introduction, and theoretical location**. Condense generic WEF/PISA motivation to 1–2 sentences, or remove if word count is tight. Lead more quickly to the core theoretical problem: creativity is ultimately attributed to *products/behaviours* through judgments; those judgments need a defensible design.

Suggested transition to adapt:

> Creative behaviour is typically recognized through evaluations of its outcomes: whether a product or action is original and effective within its context [existing `@stein1953; @runco2012`]. The consensual assessment approach delegates this evaluation to independent raters familiar with a domain [existing CAT citations]. Yet a panel's apparent consistency alone does not establish the precision with which **each individual creative product** has been measured, particularly when different products are rated by different small subsets of judges.

Do **not** suggest that CAT always yields direct single-product reliability: distinguish consensus/aggregation from estimated product-score precision.

### 3.2 `## How many raters are enough is conditional`

**Keep the best feature of the draft:** it already separates person-over-task studies from single-product studies. **Make the estimand distinction explicit at the very beginning**; the existing long catalog of numbers should become a compact comparative paragraph or small table, not the lead story. Define succinctly:

1. *Single-rating agreement* (e.g. Krippendorff ordinal α; judges' absolute concordance).
2. *Aggregate consistency* (e.g. Cronbach α for a specified number of judges; a bigger panel can increase aggregate reliability without making individual judges agree).
3. *Person-level reliability across tasks/products* (e.g. previously published G-/D-study coefficients; **literature only**, no new G-study requested).
4. *Latent product-score precision/reliability* under JRT (depends on the *particular* assigned raters and product location).

The draft already cites `@silvia2008`, `@kaufman2007`, `@hass2018`, `@vanhooijdonk2022`, `@barth2021`, `@terai2026` and `@kaufman2013`. Preserve but selectively compress: **do not compare their panel sizes as if they estimate the same quantity.** Use Long & Wang (2022, `@long2022`) as an umbrella review (84 studies; heterogeneous domains, expertise, reliability conventions), Kaufman et al. (2007) to illustrate person-level relative-versus-absolute reliability, and Forthmann et al. (2025) for the closest **response-level, JRT-based** design study. When citing Forthmann's four-rating simulation, explicitly warn that **a simulated correlation of estimated vs true latent scores of .80 is not the same as the .80 empirical marginal reliability criterion used in this football study**. If their paper expresses or squares the correlation elsewhere, resolve definitions against the original paper, not by assumption.

**Remove/soften** the broad cross-domain absence sentence (“We located no study ... for sport, music, mathematics, advertising or programming”) unless the review method and coverage justify each absence. Prefer “Published psychometric design benchmarks for ratings of individual dynamic sport actions remain scarce.” Mention nonverbal counterexamples **before** claiming a domain gap.

### 3.3 `## The verbal bias and the sport case` — centerpiece of Route B

**Rename** to e.g. `## From static creative products to situated creative actions` or `## Why creativity in action is a distinct assessment setting`.

Develop as a tight three-step argument:

**Step 1: acknowledge nonverbal CAT evidence rather than erasing it.** Concrete precedents include children's musical compositions (Hickey, 2001), creative music work and group performances (Stefanic & Randles, 2015), drawings (Dollinger & Shafran, 2005; **modified CAT comparison**), online evaluation of video choreographies (Clements et al., 2018), and football on-field behaviour (Zahno & Hossner, 2023). Hence, **do not write** “creativity judgments concern almost exclusively verbal products” or “nonverbal work has never been rated.”

**Step 2: identify the more specific undercalibrated product class.** Most *rater-number/design calibration* studies have examined verbal ideation, captions, writing and some static designs. An individual football action is not merely “nonverbal”: it is an **observable, situated, dynamic, embodied/motor action**, produced under **time-constrained, interactive competitive conditions**, and evaluated retrospectively **from contextualized video footage**. Context includes opponents, teammates, affordances, anticipated consequences and constraints. Choreography is an important dynamic precedent but typically differs from a single, opportunistic, competitive action. These features **motivate** study-specific measurement evaluation; they are **not proven causes** of poorer agreement.

**Step 3: distinguish creativity as a performed action from creativity as verbal idea generation.** Use `@zahno2023` (Zahno & Hossner, 2023) to show that on-field creative actions have been distinguished theoretically/empirically from sport-specific divergent thinking; keep appropriate existing ecological-sport citations (`@orth2017`, `@safardilha2019`, others after checking). Explain that previous football CAT-like studies already *rate actions*, but do **not** derive required **ratings per action** using a connected rater-specific model. The missing contribution is **measurement-design calibration**, not the activity of watching creative play.

**Target wording (adapt, do not copy uncritically):**

> Nonverbal creativity has a substantial assessment history, including musical compositions, drawings and choreographic performance. What remains less established is how to design ratings for *individual dynamic creative actions*. A football action can be understood as a situated solution to immediate constraints, embodied in a temporally unfolding interaction with teammates and opponents and typically judged through video after the event. Although prior sport studies have obtained expert judgments of such actions, the ratings-per-action requirements and consequences of judge heterogeneity in sparse designs have not been systematically calibrated. Rather than assuming that rater-number guidance from verbal ideas or static artifacts transfers directly, we examine those requirements empirically for football actions.

Terminology choices:

| Prefer | Avoid / qualify |
|---|---|
| **dynamic, embodied creative actions**; **situated action products** | “purely nonverbal products” (too generic); “football is the first nonverbal CAT domain” (false) |
| **produced under time constraints in an interactive competitive setting** | “time pressure causes low interrater agreement” (not tested) |
| **retrospectively evaluated from video** | “raters themselves are time-pressured” (not shown; clips looped) |
| **product-level / action-level reliability** | unqualified “creativity reliability” or “player creativity reliability” |
| **CAT-style judgment** / **CAT-informed** | canonical CAT without noting deviations from judge instructions/expertise |
| **ratings per action** | “four raters are enough” or “total panel of four suffices” |
| **in this rater pool under the fitted model and simulation design** | universal “CAT needs four judges” |

### 3.4 `## From averages to judge response theory` — deliberately shorter Route A

This section should take **no more than ~20–25% of the Introduction's argumentative space**, without stripping essential model definitions needed later. Avoid another generic primer on IRT. Highlight what the existing literature *has already done*:

- Myszkowski & Storme (2019) proposed JRT for CAT ratings, including severity/discrimination/thresholds and latent-score precision (`@myszkowski2019`).
- Primi et al. (2019) showed many-facet Rasch severity adjustment for connected partial designs (`@primi2019`).
- Forthmann, Goecke & Beaty (2025; online 2023) **already simulated required ratings per verbal response** (`@forthmann2025`); it is essential to cite this, not claim first-ever estimation.
- Goecke et al. (2024) applied JRT-based rating design to human-labeled scientific creativity responses in the context of automated scoring (`@goecke2024`); verify detailed planned-vs-realized reliability figures in the source before quoting.
- Pellegrino, Saretzki & Benedek (2025) showed that IRT adjustment sometimes makes very little practical difference to average creativity scores under comparatively high agreement (`@pellegrino2025`); this sets up the **boundary-condition** question, not an assertion of automatic superiority.

**Narrow Route A question:** Under heterogeneous, sparsely connected raters and *dynamic action products*, how much do rater-specific model assumptions change **precision, product ranking, and the number of ratings recommended**? Describe richer models as *testable* tools; the manuscript's BIC and score-stability results mean they are **not established as universally needed**. Do not describe GRM as validated ground truth.

### 3.5 `## The present study`

Keep exploratory RQ1–RQ3 and their truthful wording. **Reorder or recast contribution claims** so their priority matches Route B:

1. **Primary:** calibrate the observed and simulated reliability of *individual football-action scores* as a function of **ratings per action**.
2. **Primary:** disentangle single-rating agreement, aggregate consistency, empirical actual-score reliability and hypothetical full-panel precision (their distinct estimands and data subsets).
3. **Supporting method:** characterize severity, category usage, discrimination and information among raters under incomplete but connected assignment.
4. **Supporting method:** evaluate whether relaxing model constraints affects fit, estimated action scores and design recommendations.

Use this two-sentence gap/aim formulation immediately before the RQs:

> The available CAT and JRT evidence does not provide a transferable ratings-per-action requirement for creative motor behaviour observed in competitive play. We therefore evaluate the reliability and rating-design demands of individual football actions in a sparse connected design, using conventional indices and JRT to separate distinct measurement questions and to examine the consequences of rater heterogeneity and model assumptions.

**Retain** the methodological modesty of existing final paragraph (“not which raters should be chosen”; expertise not tested). Replace “first JRT in sport” with “to our knowledge, among the first product-level JRT calibrations of sport actions” **only if checked**, or remove priority language altogether.

## 4. Exact Discussion revision plan

The current Discussion is technically careful but **RQ-led** and somewhat detached from the new domain message. For JCB, preserve all important RQ findings and caveats but refocus the order and the synthesis.

### 4.1 Begin `# Discussion` with a 100–160-word integrative answer, *before* the RQ1 subsection

Suggested opening:

> This study examined what reliable assessment means when the creative product is a football action rather than a verbal idea or static artifact. Across 3,841 actions, agreement between individual ratings was modest, a large-panel consistency coefficient was high, and the empirical reliability of the sparsely observed GRM scores was appreciably lower. These figures do not conflict: they describe different quantities and, in part, different sets of data. Within the fitted model and examined rater pool, simulations indicated that approximately four independent ratings per action were needed to exceed a mean reliability benchmark of .80. Raters also differed in severity, category use and discrimination, while the practical influence of model flexibility was more qualified than fit tests alone suggested. Together, the findings show why the design of creativity judgments should be calibrated for the products and raters actually being studied.

Make no claim that *dynamic nature itself caused* the observed numbers; there is no comparative verbal-product arm.

### 4.2 Revise `## RQ1: Reliability and the number of ratings per action`

Keep the numerical comparison, all existing qualifications, and distinction between observed `rel_post` and simulated marginal reliability. Then put **Forthmann et al. (2025) as the closest comparison first**, not just generic studies of poems/captions. Explicitly note **different reliability criteria** and **non-comparability of four as a universal threshold**. Other studies illustrate conditionality, not direct replication. Explain the design implication: 4 in this pool under this scoring model/normal-prior simulation and .80 convention, not an absolute requirement. Emphasize added rating cost (7,098 added) versus improved reliability (.691 simulated actual → .837 top-up) and diminishing gains. The .80 cutoff is *pragmatic*, not a universal psychometric standard.

### 4.3 Revise `## RQ2: Raters differ`

Link observed severity, rating styles, discriminations and imprecision to **Hickey (2001)** (very different judge-group agreement on the same music) and **Clements et al. (2018)** (expertise/experience related to judgments of choreography), and to **Primi (2019)** (partial-design severity bias). These precedents **reinforce** that ratings depend on rater characteristics. They do **not** license a claim that football experts are always better or that rater expertise *caused* the differences here. No rater-quality rankings, coach-selection rule, or precise minimum calibration-block size follows from current data.

### 4.4 Revise `## RQ3: Constraints and consequences for scoring`

Move from “fit wins” to **“does flexibility matter for substantive inference?”** Emphasize the tension: LR/AIC reject constraints, BIC nearly ties GRM and M1, and rank correlations across fitted models remain very high. Cite **Pellegrino et al. (2025)** as precedent for the question whether latent rater correction meaningfully changes scores; note their *different data conditions*. Distinguish (i) improved likelihood-based fit, (ii) rater-effect characterization, (iii) changed observed ranking, and (iv) **unproven predictive accuracy**. Retain existing fairness caveat comparing τ-b on tied raw scores with Spearman ρ on model scores. Do not claim “JRT improves accuracy” or “GRM required” without the forthcoming predictive tests.

### 4.5 Retitle and strengthen `## Designing creativity-rating studies for nonverbal, time-pressured products`

Suggested heading: **`## Implications for assessing creative actions`**. Make a brief ladder of implications: 

- **For theory/operationalization:** observed creative *actions* are an ecologically situated product class, distinct from verbal ideas about possible actions; CAT-style judgment is possible but nonverbality itself is not novel.
- **For measurement:** report **single-rating agreement**, **reliability of actually used scores**, number of ratings/action and coverage; a high large-panel alpha does not validate sparsely observed action scores.
- **For design:** plan ratings/action from a pilot and model-calibrated sensitivity analysis; ensure **connectedness**, and propose a common anchor/calibration block as a **recommendation requiring prospective evaluation**, *not* an empirically tested improvement in this dataset.
- **For modeling:** consider rater-adjusting ordinal models, uncertainty of parameter estimates, and sensitivity of scores to constraints. Present the result as a **conditional benchmark**.

Preserve or shorten the existing six-point callout. Verify the claim “common calibration set improves precision” as a recommendation grounded in linkage logic, **not** one demonstrated by an anchor-set experiment here. Consider a single concise figure/table explaining four indices rather than a long duplicated callout; do not alter tables until the user approves.

### 4.6 `## Limitations and future research`

**Retain explicitly**: sparse connected design; non-recognition selection; simulation with fixed parameters and normal θ; local-dependence diagnostics with little power; scoring-model reliance and imperfect fit; BIC/AIC/LR tension; limited rater-parameter precision; two partly undescribed rater pools and unverified expertise; supplied creativity definition and other CAT deviations; no direct domain comparison; video cues and contextual dependence; possible technical correctness/aesthetic overlap; observational differences in naturally occurring k; no evidence that time pressure lowered agreement. The manuscript currently flags many of these; place the lack of **cross-domain comparative design** and **expertise assessment** near the top because they are central to Route B.

New analyses are planned separately (**see `02_additional_analyses_plan.md`**). In this *writing-only pass*:

- Insert marker `**[ANALYSIS PENDING: matched classical/JRT reliability-by-k comparison]**` where the new results would affect the RQ1 interpretation.
- Insert `**[ANALYSIS PENDING: predictive raw-mean vs JRT comparisons]**` in RQ3/limitations.
- Insert `**[ANALYSIS PENDING: k sensitivity to model constraints and parameter uncertainty]**` by the design recommendation.
- Optionally insert `**[ANALYSIS PENDING: network/anchor design sensitivity]**` by the calibration-set recommendation.
- **Do not invent values, rewrite conclusions as if analyses were complete, or remove the corresponding limitations in advance**. Do not add a new G-study: it is expressly excluded from scope.

### 4.7 `# Conclusion`

Lead with contribution to **assessing creative actions**; follow with the **conditional four-ratings/action** finding; conclude with general design lesson. Remove any suggestion that nonverbal CAT is new or that the number transfers to *all* embodied products. Suggested final sentence:

> Our results illustrate that reliable creativity assessment is not achieved by choosing a fixed panel size in the abstract: it requires matching the rating assignment, rater model and reliability criterion to the creative products whose scores will actually be used.

## 5. Claim-to-reference map (external literature; use accurately)

| Claim to support | Most useful study | Evidence / limitation |
|---|---|---|
| Subjective assessment practice is heterogeneous across domains, rater expertise and indices | **Long & Wang (2022)** [`@long2022`] | Review of **84 studies**; alpha/correlations common; *not* an empirical universal panel-size prescription. |
| JRT proposed for creativity products and judge-specific parameters | **Myszkowski & Storme (2019)** [`@myszkowski2019`] | JRT conceptual formulation; **not** a first raters-needed simulation. |
| Rater severity affects sparse rating-design comparisons | **Primi et al. (2019)** [`@primi2019`] | Many-facet Rasch applications; strength is severity correction and incomplete assignment; not evidence for GRM superiority. |
| Prior JRT rater-number simulations do exist | **Forthmann et al. (2025; online 2023)** [`@forthmann2025`] | 3,236 AUT responses, N=209, 3 original raters; ~4 ratings/response for their **latent-score recovery criterion**. Do **not** equate their correlation criterion with this article's .80 marginal reliability. |
| Prospective JRT-supported human ratings in scientific verbal creativity | **Goecke et al. (2024)** [`@goecke2024`] | Human rated scientific-creativity text used in automatic-scoring research, with JRT reliability estimates; **verify exact 40-rater/four-rating design numbers in full text** before including. |
| Adjusted and raw creative scores can coincide | **Pellegrino et al. (2025)** [`@pellegrino2025`] | IRT-adjusted and raw scores correlated >.99 in their DT samples; no general proof that JRT is unnecessary. |
| Person-level design reliability differs from single-product precision | **Silvia et al. (2008)** [`@silvia2008`], **Kaufman et al. (2007)** [`@kaufman2007`] | Different targets (trained DT judges, participants over tasks/captions); do not directly compare *k* values to product-level JRT. |
| Rater type matters for same musical products | **Hickey (2001)** [`@hickey2001`] | 11 compositions, interjudge reliability reported to vary substantially across judge groups (~.04–.73); verify each group's exact figure if using the complete sequence. |
| Nonverbal CAT in music performances | **Stefanic & Randles (2015)** [`@stefanic2015`] | Ratings of individual music compositions and group performances; agreement depends on judged aspect (e.g. aesthetic sensitivity). |
| Visual/nonverbal creativity is already studied | **Dollinger & Shafran (2005)** [`@dollinger2005`] | 200 drawings with artist vs *calibrated* psychologist judges; their modified procedure is **not canonical CAT**. |
| Embodied dynamic creativity is already judged | **Clements et al. (2018)** [`new BibTeX key, e.g. `@clements2018`] | 23 short choreography videos, **850** final evaluators, experience predicts evaluations; not football and not a k-calibration study. |
| Sport creativity already includes CAT-like judgments of actions | **Zahno & Hossner (2023)** [`@zahno2023`] | Expert judgments of actions in a field study; clear direct precedent, differentiates on-field creative actions from DT. |
| Novelty/limitations of novice ratings | **Kaufman et al. (2008)** [`@kaufman2008a`], **Kaufman et al. (2013)** [`@kaufman2013`], **Ceh et al. (2022)** [`@ceh2022`, confirm existing key] | Evidence against treating raters as exchangeable experts or assuming that more novices automatically match an expert criterion. Verify any precise panel-size/correlation figures flagged in manuscript first. |

**Important:** Do not add all sources indiscriminately to the manuscript. The purpose of the ledger is to identify evidence for specific sentences. Keep the final paper focused. Its bibliography must include only works actually cited; this **handoff document** intentionally includes a broader research reference list below.

## 5a. Concise empirical evidence digest (from literature review; not manuscript data)

This digest is designed to prevent the local AI from losing the **numerical results and their estimands** during rewriting. The published sources remain the authority; where a quantitative detail is flagged for checking, **do not insert it until verified in the full paper**.

| Study | Design or sample | Relevant quantitative finding | Correct inference |
|---|---|---|---|
| **Long & Wang (2022)** | Literature review of **84** subjective-assessment studies | Domains, judges, scales and reliability indices varied substantially; Cronbach alpha and score correlations dominated reliability evidence. | There is no context-free CAT reliability standard; not a meta-analytic common minimum k. |
| **Forthmann et al. (2025)** | **3,236** verbal AUT responses from **209** individuals, originally rated by three judges; JRT/GPCM simulations | Observed single-rating agreement/consistency indices reported as ICC absolute **.42** and consistency **.56**; **four** simulated ratings/response exceeded their average **latent-score correlation of .80**, while three did not. | Closest design precedent, but their **correlation** threshold is not numerically equivalent to our **empirical marginal reliability .80**. The coincidence of “four” is *not* a direct replication under the same estimand. |
| **Goecke et al. (2024)** | Scientific-creativity *verbal* human ratings used to train an automated scorer | Earlier synthesis identified a prospective plan of **40 judges**, **four ratings for 50% of responses**, expected reliability **.822**; realized GPCM/GRM reported approx **.731/.742**. **Check against full article/supplement before importing details**, because automated scoring is the article's main focus. | Realized precision may diverge from planned simulation, and JRT-based planning is not novel in itself. |
| **Pellegrino et al. (2025)** | **202** individuals; three divergent-thinking tasks; GRM / many-facet scoring reanalysis | IRT-adjusted versus conventional scores reportedly **r > .99** in complete data and very similar under simulated missingness. | Rater-model adjustment need not substantially alter scores when the studied agreement/scoring conditions are favorable. |
| **Kaufman et al. (2007)** | **81** participants, **12** captions, **4** judges; person-level generalizability/phi | Original 12-caption×4-judge design: **g≈.79**, **Φ≈.75**; projected ≈**15 captions and 5 judges** for Φ around .80 (confirm precision of design table before quotation). | Object is person across captions, not single caption score; g and Φ are different targets. |
| **Silvia et al. (2008)** | Verbal divergent-thinking responses | Prior study's task-/person-level scoring has motivated statements that roughly **2–3 trained judges** could be sufficient in some DT settings; **verify the exact D-study attribution** in local `@silvia2008` source before using numerical claims. | Cannot transfer this range directly to model-based single-action precision. |
| **Hickey (2001)** | **11 children's musical compositions** and several groups of judges | Reported interjudge reliabilities ranged approximately from **.04 (composers)** to **.73 (music theorists)**, with intermediate groups. Verify exact group labels/index before reporting all values. | Product medium and **judging population** jointly matter; nonverbal CAT is not new. |
| **Clements et al. (2018)** | **23 three-minute choreography videos** and **850** final online evaluators | Contemporary choreography experience and self-rated creative expertise were associated with evaluations. | Dynamic embodied nonverbal assessment already exists, but this was **not a k-rater design-calibration study**. |
| **Ceh et al. (2022)** | **160** novice creativity judges | Rater discernment/leniency varies; lower-creativity items tended to show stronger agreement than highly creative ones (verify the exact contrast if quoted quantitatively). | Rater characteristics and product-score range are relevant design conditions. |
| **Zahno & Hossner (2023)** | Football on-field actions judged by football experts (the earlier research synthesis reports **5 experts**, mean **22.2** coaching years; confirm exact panel details if quoting) | Field experiment found improved divergent thinking did **not** map directly to creative on-field actions; motor-skill training more strongly improved creative on-field actions. | Action products have direct precedent, and actions are not just verbal ideation translated into sport. |
| **Stefanic & Randles (2015)** | Music compositions and small-group performances by music-education students | Some dimensions were more reliable than others; aesthetic-sensitivity alpha was reported around **.67–.69**. | Reliability can vary across *judged dimensions*, not just verbal vs nonverbal medium. |

Do not combine these rows into a simplistic “minimum number of judges by domain” list: the studies use **different sampled targets, rater pools, reliability coefficients, and product units**. Product-level JRT recommendations apply to *ratings per product* under specified model and assignment assumptions; person-level results typically combine *raters and number of responses/tasks*.

## 6. Quality-control and completion checklist

- [ ] Intro leads with **ratings of situated action products** and the difference between consensus and measurement precision, not “JRT finally used.”
- [ ] Prior visual/music/dance/football studies explicitly acknowledged; the precise **rating-design** gap survives.
- [ ] JRT precedents, especially Forthmann (2025) and Pellegrino (2025), treated accurately.
- [ ] No false empirical transfer of verbal ratings-per-response to video action scores.
- [ ] “Four” always attributed to **model/simulation, this sample, criterion, scale and rater pool**.
- [ ] “Time pressure” describes **action production**, *not* the judges; no unsupported causal assertion.
- [ ] Numbers and uncertainty statements match manuscript (including 18-rater pairwise alpha caveat).
- [ ] Discuss **why model complexity may or may not matter**, with AIC/LR–BIC tension and score stability.
- [ ] New analysis placeholders remain placeholders; no G-study analysis requested.
- [ ] All new references valid and present in `.bib`, all retained citation keys compile, no broken Quarto cross-references.
- [ ] Discussion and conclusion reflect JCB's creativity-measurement audience, with football still theoretically substantive.

## 7. Reference integration and checks

`manuscript.qmd` currently declares `bibliography: /home/max/drive/phd_library.bib`, not an embedded bibliography. Use **existing BibTeX keys** where available. For newly added works (e.g. Clements), insert or request a correct `.bib` entry. Do not fabricate a reference or force a new key that conflicts with an existing one. Use official DOI records/full texts to verify author order, years and exact numeric claims, including items presently flagged `FI-17`. The following are **real, identifiable sources** with full journal citation metadata and source links; the `Contribution` text is a research note, not text to paste into the publication's reference list.

## Full reference list for the literature synthesis (with contribution of each)

1. **Ceh, S. M., Edelmann, C., Hofer, G., & Benedek, M. (2022).** Assessing raters: What factors predict discernment in novice creativity raters? *The Journal of Creative Behavior, 56*(1), 41–54. https://doi.org/10.1002/jocb.515  
   **Contribution:** Novice raters show heterogeneous discernment, leniency and behaviour; helps qualify rater exchangeability. **Existing draft key:** likely `@ceh2022` (confirm).

2. **Clements, L., Redding, E., Sell, N. L., & May, J. (2018).** Expertise in evaluating choreographic creativity: An online variation of the Consensual Assessment Technique. *Frontiers in Psychology, 9*, Article 1448. https://doi.org/10.3389/fpsyg.2018.01448  
   **Contribution:** A major dynamic/embodied counterexample to “nonverbal products ignored”: 23 choreography videos, 850 online evaluators; differences related to creative and choreographic experience. **Add key:** `@clements2018` if absent.

3. **Dollinger, S. J., & Shafran, M. (2005).** Note on consensual assessment technique in creativity research. *Perceptual and Motor Skills, 100*(3), 592–598. https://doi.org/10.2466/pms.100.3.592-598  
   **Contribution:** Drawings and artist/psychologist ratings (N=200 drawing producers); *modified* calibration procedure warns against broad novelty claims and conflation with canonical CAT. **Draft key:** `@dollinger2005`.

4. **Forthmann, B., Goecke, B., & Beaty, R. E. (2025).** Planning missing data designs for human ratings in creativity research: A practical guide. *Creativity Research Journal, 37*(1), 167–178. https://doi.org/10.1080/10400419.2023.2250976  
   **Contribution:** Most relevant established **JRT-based rater-number simulation** for verbal AUT responses. Online publication **2023**, print issue **2025**; use one consistent bibliographic year keyed to your `.bib`. Demonstrates ~four ratings/response under their **particular score-recovery criterion**, not universal four-rating rule. **Draft key:** `@forthmann2025`.

5. **Goecke, B., DiStefano, P. V., Aschauer, W., Haim, K., Beaty, R., & Forthmann, B. (2024).** Automated scoring of scientific creativity in German. *The Journal of Creative Behavior, 58*(3), 321–327. https://doi.org/10.1002/jocb.658  
   **Contribution:** Uses JRT-calibrated human creativity scoring in a large German-language scientific-ideation dataset as basis for automatic scoring; human-rating design is relevant, but this is **primarily an automated-scoring paper**, not a dedicated JRT methods comparison. Inspect the original paper or supplement before quoting detailed planned/observed reliability. **Draft key:** `@goecke2024`.

6. **Hickey, M. (2001).** An application of Amabile's consensual assessment technique for rating the creativity of children's musical compositions. *Journal of Research in Music Education, 49*(3), 234–244. https://doi.org/10.2307/3345709  
   **Contribution:** Nonverbal music; rater-group-dependent agreement (reported values range approximately .04–.73). **Draft key:** `@hickey2001`.

7. **Kaufman, J. C., Lee, J., Baer, J., & Lee, S. (2007).** Captions, consistency, creativity, and the consensual assessment technique: New evidence of reliability. *Thinking Skills and Creativity, 2*(2), 96–106. https://doi.org/10.1016/j.tsc.2007.04.002  
   **Contribution:** Illustrates how relative and absolute dependability differ with **numbers of captions and raters** for person-level scores (81 participants, 12 captions, four judges), not a product-level JRT benchmark. **Draft key:** `@kaufman2007`.

8. **Kaufman, J. C., Baer, J., Cole, J. C., & Sexton, J. D. (2008).** A comparison of expert and nonexpert raters using the consensual assessment technique. *Creativity Research Journal, 20*(2), 171–178. https://doi.org/10.1080/10400410802059929  
   **Contribution:** Nonexpert panels can show low agreement with one another and with expert judgments; avoid asserting that large novice panels substitute for domain expertise. **Draft key:** `@kaufman2008a` (verify this exact key and figures).

9. **Kaufman, J. C., Baer, J., Cropley, D. H., Reiter-Palmon, R., & Sinnett, S. (2013).** Furious activity vs. understanding: How much expertise is needed to evaluate creative work? *Psychology of Aesthetics, Creativity, and the Arts, 7*(4), 332–340. https://doi.org/10.1037/a0034809  
   **Contribution:** Comparative novice/quasi-expert/expert judgments of stories/designs. **Bibliographic note:** 2013 publication, volume 7, issue 4, pages 332–340 verified against indexed citations; confirm the final entry in the local `.bib`. **Draft key:** `@kaufman2013`.

10. **Long, H., & Wang, J. (2022).** Dissecting reliability and validity evidence of subjective creativity assessment: A literature review. *Educational Psychology Review, 34*(3), 1399–1443. https://doi.org/10.1007/s10648-022-09679-0  
    **Contribution:** Review of **84 studies**; domain/rater differences; prevalence of alpha and score correlations; central rationale for transparent psychometrics. **Draft key:** `@long2022`.

11. **Myszkowski, N., & Storme, M. (2019).** Judge response theory? A call to upgrade our psychometrical account of creativity judgments. *Psychology of Aesthetics, Creativity, and the Arts, 13*(2), 167–175. https://doi.org/10.1037/aca0000225  
    **Contribution:** Introduces the judge-as-item IRT framing; motivates severity, discrimination, scale use and product-specific uncertainty. Does **not** establish a rater-count benchmark. **Draft key:** `@myszkowski2019`.

12. **Pellegrino, G., Saretzki, J., & Benedek, M. (2025).** Controlling rater effects in divergent thinking assessment: An item response theory approach to individual response and snapshot scoring. *Journal of Intelligence, 13*(6), Article 69. https://doi.org/10.3390/jintelligence13060069  
    **Contribution:** Conventional and IRT-adjusted DT scores were *extremely similar* (reported correlation >.99 in studied conditions), making JRT utility a **conditional empirical question**. **Draft key:** `@pellegrino2025`.

13. **Primi, R., Silvia, P. J., Jauk, E., & Benedek, M. (2019).** Applying many-facet Rasch modeling in the assessment of creativity. *Psychology of Aesthetics, Creativity, and the Arts, 13*(2), 176–186. https://doi.org/10.1037/aca0000230  
    **Contribution:** Separates rater severity from creativity under partially overlapping designs; shows the benefits of adjusted scoring. **Name-key caution:** some university repositories index Jauk as “Jauk-Frank”; confirm published author line. **Draft key:** `@primi2019`.

14. **Silvia, P. J., Winterstein, B. P., Willse, J. T., Barona, C. M., Cram, J. T., Hess, K. I., Martinez, J. L., & Richard, C. A. (2008).** Assessing creativity with divergent thinking tasks: Exploring the reliability and validity of new subjective scoring methods. *Psychology of Aesthetics, Creativity, and the Arts, 2*(2), 68–85. https://doi.org/10.1037/1931-3896.2.2.68  
    **Contribution:** Classic subjective verbal DT scoring/reliability comparator; person/task level differs from action-product score precision. **Draft key:** `@silvia2008`.

15. **Stefanic, N., & Randles, C. (2015).** Examining the reliability of scores from the consensual assessment technique in the measurement of individual and small group creativity. *Music Education Research, 17*(3), 278–295. https://doi.org/10.1080/14613808.2014.909398  
    **Contribution:** CAT-type ratings for individual/group music; dependability varies by the criterion judged (including aesthetic sensitivity); not evidence for fixed rater-number requirements across genres. **Draft key:** `@stefanic2015`.

16. **Zahno, S., & Hossner, E.-J. (2023).** Creative actions in team sports are rooted in motor skills rather than in a divergent thinking ability. *German Journal of Exercise and Sport Research, 53*, 206–216. https://doi.org/10.1007/s12662-022-00847-6  
    **Contribution:** Direct **on-field football creativity expert-rating** precedent; differentiates observed creative actions from DT scores; prevents “first sport CAT” overclaims. **Draft key:** `@zahno2023`.

**Citation-boundary note:** Existing manuscript sources not reproduced in this handoff list (`@barth2021`, `@terai2026`, `@hass2018`, `@vanhooijdonk2022`, `@kempe2018`, `@joode2023`, `@cseh2019`, CAT foundational literature, etc.) should **remain in the manuscript bibliography** if still cited. Their detailed claims are currently marked for verification inside the `.qmd`; do **not** silently replace those with the above synthesis or assume that absent from this targeted handoff = non-existent. This bibliography covers all the core **research evidence explicitly recommended in this brief**, not every reference in the full existing manuscript.

