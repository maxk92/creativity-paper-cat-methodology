# Journal positioning and title options

**Default editing target:** **The Journal of Creative Behavior (JCB)**  
**Secondary option:** **Behavior Research Methods (BRM)**, only after substantive method expansion  
**Optional fallback:** *Creativity Research Journal (CRJ)*, if the paper is positioned between domain creativity and methodological design.

This is an **editorial strategy file** for a local AI instance. **Do not submit, alter the chosen journal or select a final title on the author's behalf.** Preserve the present `manuscript.qmd` title as a historical option; place the suggestions below into the change log and offer a well-reasoned choice. The active manuscript should be prepared for **JCB** unless instructed otherwise. Read `01_manuscript_revision_instructions_JCB.md` and `03_proposed_abstract.md` first.

## 1. Journal comparison

| Dimension | JCB (**primary**) | BRM (**alternative only with expanded methods**) | CRJ (optional fallback) |
|---|---|---|---|
| Core reader question | What can we learn about **valid and dependable creativity assessment across types of creative behaviour**? | What **generalizable measurement method, design rule or computational tool** has been developed/evaluated? | How does creativity measurement/assessment work across creative products or domains? |
| Leading novelty | **Empirical calibration of dynamic, situated, embodied creative action products**; rating-design conditionality | **General framework** for sparse human rating design under heterogeneous raters, with football as empirical test case | Bridge between domain-specific psychometrics and empirical creativity judgment |
| Role of sport | **Substantive measurement domain**; creative actions as products, not sport-specific performance outcome | **Example dataset** illustrating transferable method/simulation results | Substantive illustrative domain |
| Role of JRT | Informative model for severity/threshold/discrimination/precision | Core methodological architecture, model comparison and guidance, ideally software | Methodological perspective, more prominent than in JCB but less demanding than BRM |
| Current manuscript fit | **Good** after literature and discussion refocus | **Possible but currently insufficient** for stand-alone BRM-style methodological novelty | Plausible with current empirical emphasis |
| Additional work most likely expected | Matched k curves, model-robustness and held-out comparison strengthen paper; not all are submission preconditions | Factorial simulations, model misspecification, cross-validated prediction, parameter-recovery/connectedness analysis, reusable code/tool | Targeted simulations and clear distinction from previous JRT rating-design work |

**Journal sources to check at actual submission:**

- JCB official [author information](https://onlinelibrary.wiley.com/page/journal/21626057/homepage/forauthors.html): invites empirical, methodological and theoretical articles **directly addressing creativity** and explicitly requests a significant contribution to creativity scholarship. The currently surfaced author page describes **6,000–12,000 words including references** for Original Articles; an older Wiley “guide” URL shows a different/shorter range. **The local editor must verify the current author page, article category, template, abstract and style rules before final formatting; do not rely on the older page.**
- BRM official [Psychonomic Society journal page](https://www.psychonomic.org/page/brm) and [Springer journal](https://link.springer.com/journal/13428): scope centers on **methods, techniques and instrumentation** in experimental psychology, with interest in computational approaches. Check current Springer submission instructions when/if switching targets.
- CRJ official [journal page](https://www.tandfonline.com/journals/hcrj20): check live aims/author guidelines before treating it as a target. Forthmann et al. (2025) is a direct comparator already published here.

## 2. JCB: mandatory framing decisions for the current manuscript

### Opening and conceptual emphasis

- Present **creative behaviour as a product that is evaluated by people**, then explain what makes an embodied action an informative special case. The distinctive case is an **individual action unfolding in an interactive, time-constrained setting and later judged through video**; avoid the overbroad “nonverbal is understudied” claim.
- Explicitly **acknowledge prior nonverbal CAT work** (music, drawing, choreography) and prior **football action judgments**. Readers should see a careful extension of creativity-assessment research, not an unfounded claim of discovery.
- Rater counts are **design parameters conditional on the product, sample, scale and reliability estimand**. Explain difference between single-rating agreement, large-panel consistency, and latent product-score reliability in plain but technical language. The .80 criterion is a **pragmatic target, not a field-wide requirement**.
- Explain JRT succinctly as the way to examine systematic judge differences and individual action-score precision. JRT is not the main idea, and the model fit disagreement (LR/AIC vs BIC) must be part of the message.
- Keep football as *a contribution to studying creative action*; don't let operational details of tactical evaluation overtake the creativity-measurement story.

### Suggested JCB article architecture

1. **Introduction** (concise): creative products and CAT; what does “reliable ratings” mean?; prior verbal and nonverbal product assessment; under-calibrated *dynamic situated actions*; JRT solution and RQs.
2. **Method**: clarify video stimulus unit, rater pool expertise, scale/creativity instructions and deviations from canonical CAT, connectedness, data exclusions, model constraints, indices and simulations.
3. **Results**: use existing RQ1–RQ3 structure; open with a compact **“which reliability of which score?”** table; show k curve and conditional benchmark early; model fit/rater heterogeneity later. Await analyses in companion file.
4. **Discussion**: one paragraph integrating the whole claim; conditional benchmark compared with **Forthmann et al. (2025)**; rater heterogeneity and judge literature; model assumptions in context of **Pellegrino et al. (2025)**; practical guidance for dynamic actions; limitations; conclusion.
5. **Supplement**: extensive per-rater estimates, all alternative-model fit/diagnostic plots, missingness/network details, simulation specifications and reproducible code/data description. Keep core insights and uncertainty in the main text.

### Likely JCB reviewer concerns (write proactively)

1. **Is this canonical CAT?** No, because a creativity definition was shown and domain expertise was not established; present the design as *CAT-style/CAT-informed* and explain the effect this may have on generalization.
2. **Was CAT already used for sport and dance?** Yes: do not claim novelty in the presence of earlier football and choreography video ratings. The new step is psychometric calibration of **individual actions** with sparse judges.
3. **Why four ratings?** It is model-dependent, conditional and .80 is a chosen benchmark; report the whole k curve and costs, not a commandment. Distinguish the **Forthmann** correlation criterion from this manuscript's marginal reliability criterion.
4. **What practical improvement does JRT provide?** Show rater-differences and conditional precision; be transparent that better predictive accuracy over the raw mean is *unproven* until the held-out test is implemented.
5. **Are the results interpretable without deep IRT expertise?** Include a simple four-estimand explanation and visualize the implications for a study of single actions with only one/two ratings.
6. **Are model assumptions credible?** Discuss 90% sparse cells, limited local-dependence diagnostics, heavy imputation for S-X², normal latent prior and item-parameter uncertainty; no false “fit established” claim.

### Submission-readiness checklist for the JCB editor

- [ ] Creativity-assessment relevance evident in **title, first abstract sentence, last intro paragraph, first discussion paragraph and conclusion**.
- [ ] Nonverbal counterexamples and prior sport actions appropriately cited, including Clements, Hickey, Zahno & Hossner.
- [ ] Correct **number-of-ratings per action** phrasing throughout.
- [ ] Distinct α types/subsets described; 18-rater pairwise-covariance α not overclaimed.
- [ ] Actual, simulated, hypothetical values visually separated.
- [ ] New analysis placeholders retained, **without falsifying completed findings**.
- [ ] Source bibliography `.bib` contains all newly added references; Quarto citations compile.
- [ ] Main text is lean enough for the current author instructions; detailed estimation is in supplement where journal policy allows.
- [ ] Ethics, rater background/consent, data sharing and analysis availability filled in with **verified** information.

## 3. Title suggestions — JCB first

Place the **full list** in the editor change log. Do not replace the YAML title until the author selects one. The first two are strongest for the intended narrative.

### JCB / Route B (recommended order)

**JCB-1 (recommended):**

> **Rating Creativity in Action: Reliability, Rater Heterogeneity, and Rating Requirements for Football Actions**

Why: broad creativity hook, signals dynamic action and the two practical questions; does not misrepresent novelty.

**JCB-2 (strong alternative):**

> **How Many Ratings Are Enough for a Creative Action? Evidence From Football and Judge Response Theory**

Why: memorable reader question, but make clear inside paper that the figure is conditional; avoids promising one universal number.

**JCB-3:**

> **Measuring Creativity in Motion: Rater Differences and the Reliability of Football Action Judgments**

Why: foregrounds embodied movement; “in motion” is broader and slightly more metaphorical.

**JCB-4:**

> **Beyond Panel Agreement: Assessing the Reliability of Creative Actions in Football**

Why: communicates the reliability-estimand paradox; useful when RQ1 is the dominant story.

**JCB-5:**

> **From Creative Ideas to Creative Actions: Calibrating Creativity Ratings in Football**

Why: positions action products relative to verbal divergent-thinking paradigms; **do not** imply the paper experimentally compares verbal and action products.

**JCB-6:**

> **How Reliably Can We Rate Creativity in Action? A Judge Response Theory Study of Football**

Why: good compromise for creativity-measurement readership and technical audience.

**JCB-7 (technical leaning):**

> **Rating-Design Requirements for Dynamic Creative Products: Judge Response Theory Applied to Football Actions**

Why: narrower technical contribution; avoid this if it makes the paper sound like a general simulation-method breakthrough.

**JCB short-title options** (confirm actual character limits before using): `Reliability of Creative-Action Ratings`; `Rating Creativity in Action`; `Judging Football Creativity`.

### BRM / broader methods (use **only** if the paper is materially extended)

**BRM-1:** **Planning Sparse Creativity Rating Designs Under Heterogeneous Judges: Agreement, Precision, and Model Robustness**

**BRM-2:** **How Many Human Ratings per Product? Model-Based Design Calibration Under Rater Heterogeneity**

**BRM-3:** **Evaluating Sparse Ordinal Rating Designs: Latent-Score Recovery and Predictive Performance Across Rater Models**

**BRM-4:** **Rating-Design Calibration in Psychological Research: When Do Rater Effects Change Reliability Requirements?**

These titles **promise a general method/simulation comparison**. Do **not** use them for the current football-specific empirical paper without implementing and reporting the methodological expansion.

### CRJ (middle ground)

**CRJ-1:** **The Reliability of Creativity Judgments Depends on the Product: Evidence From Football Actions**

**CRJ-2:** **Rater Heterogeneity and Ratings per Creative Product: A Judge Response Theory Analysis of Football Actions**

The CRJ titles signal a creative-product psychometric finding and explicitly distinguish the paper from earlier verbal rater-number simulations.

## 4. Only if switching from JCB to BRM: required manuscript changes

The current findings and Route B are a **stronger JCB story**. A BRM submission would need to shift from “one important creative product domain” to a **transferable, reproducible statistical decision framework** for sparse human ratings. Do **not** simply revise the cover letter or title.

**Required expansion (minimum credible package):**

- Implement **P1 analyses A–C** from `02_additional_analyses_plan.md`, prioritizing matched estimand curves, out-of-sample predictive comparison and robustness of k under model misspecification. Include **parameter uncertainty (D)** if feasible.
- Prefer a **factorial simulation** varying severity dispersion, discrimination heterogeneity, category-threshold heterogeneity, overall panel size, ratings per product, assignment-network connectedness, sample size, latent distribution and model misspecification. Separate **data-generating model** from **fitted model**. Output interpretable regions in which classical and JRT-based rules diverge and in which the simple mean versus JRT scores meaningfully differ.
- Provide **reusable code**, a documented design-planning example and computational reproducibility materials. The football dataset is one empirical test of the framework.
- Add a methods-driven abstract/Introduction: “Sparse human evaluations pose a general measurement-design problem...” The first-page question becomes **which design and modeling assumptions yield dependable latent product estimates**, not primarily which creative actions are special.
- Keep the evidence that dynamic sports creativity was rated before; do not mischaracterize sport work as absent just to claim novelty.
- **Still exclude a new G-study/D-study**: expansion should rely on model comparison, predictive checks and designed simulations, not generalizability-theory development.

**BRM reviewer test:** If football/video/action could be swapped for almost any other ordinal multi-judge dataset without changing the paper's methodological insight, and the simulation/tools teach a broadly usable procedure, the paper may be sufficiently methods-oriented. If its key contribution remains the conditional four-ratings benchmark **for one sport-action rater pool**, stay with JCB or CRJ.

## 5. Final editorial handoff order

1. Read original `manuscript.qmd` completely and preserve its analytical and Quarto details.
2. Apply **`01_manuscript_revision_instructions_JCB.md`** with JCB-focused Route B and ≤25% narrowed Route A; cite references carefully and return a change log.
3. Offer the JCB title options in this file; **do not choose one** without the author.
4. Replace YAML abstract only with an author-approved version from **`03_proposed_abstract.md`** and align final numbers with verified Results.
5. Leave pending placeholders for additions in **`02_additional_analyses_plan.md`**, which will be run as a **later, independent** phase.
6. Recheck current author guidelines and ethics/data statement; export a clean manuscript and a traceable reference/figure/change report.
