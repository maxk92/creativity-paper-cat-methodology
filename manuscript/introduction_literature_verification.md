# Literature verification checklist — Introduction

**Working source:** `introduction_final.qmd` (clean Introduction accepted after round 3).  
**Companion sources:** `introduction_relocation_notes.md` and original `manuscript(1).qmd`.  
**Status:** Pending verification. This document identifies claims to check; it does not report a new literature search or certify the citations.

The complete bibliography (`/home/max/drive/phd_library.bib`) and primary-source full texts were not supplied. References are identified by their exact existing Quarto citekeys, with author–year labels where identifiable from manuscript context. Labels are working identifiers, not independently verified bibliographic records. Export the corresponding BibTeX entries before starting verification; do not invent titles, author lists, DOIs or page numbers. All passages in section 2 labelled verbatim are from the final Introduction, including raw Quarto citations. Line numbers refer to the **Introduction-only QMD**, not the integrated manuscript or rendered PDF. Section and paragraph anchors remain useful if line numbers shift.

## 1. Priorities

- **Critical:** C01, C03, C07, C08 — literature coverage and central novelty claim; a targeted search beyond the cited references is necessary.
- **High:** numerical benchmarks, measurement objects/criteria, specific empirical findings, CAT designation, source-to-product mappings and model assumptions.
- **Standard:** background definitions, conceptual inferences and methodological qualifications.

For each check, record the exact source identity/version, page or section/table, supporting passage or result, verdict (supported / partially supported / unsupported / not located) and any proposed revision. Do not mark a claim supported solely because a paper is topically relevant.

## 2. Current Introduction — claim-by-claim checks

### Opening paragraph

#### A01 — Standard priority

**Location:** Paragraph 1, line 3.

**Statement(s) to verify (verbatim):**

```markdown
Although creativity is commonly defined in terms of originality and effectiveness [@stein1953; @runco2012], a definition alone does not specify how to measure these qualities [@barbot2019].
```

**References / citekeys:** `@stein1953`, `@runco2012`, `@barbot2019`.

**Verification task:** Stein (1953) and Runco & Jaeger (2012): verify the terms novelty/originality and usefulness/effectiveness. Barbot (2019): check whether the specific definition–operationalisation distinction is supported, rather than only a general critique of creativity assessment.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### A02 — High priority

**Location:** Paragraph 1, line 3.

**Statement(s) to verify (verbatim):**

```markdown
One widely used approach to product assessment is to draw on the judgements of others [@paca2019]. The consensual assessment technique [CAT; @amabile1982; @hennessey2011; @kaufman2024] relies on independent judgements by raters familiar with the relevant domain, allowing creativity to be evaluated without prescribing an explicit scoring rubric.
```

**References / citekeys:** `@paca2019`, `@amabile1982`, `@hennessey2011`, `@kaufman2024`.

**Verification task:** Verify that `@paca2019` is the intended review and supports the prevalence of other-ratings in product assessment. Amabile (1982), Hennessey et al. (2011) and Kaufman et al. (2024): verify independent ratings, domain familiarity/expertise, and whether lack of a prescribed rubric is a typical feature rather than a necessary condition. Check which source is the best citation for each element.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### A03 — Standard priority

**Location:** Paragraph 1, line 3.

**Statement(s) to verify (verbatim):**

```markdown
Yet even raters familiar with the same domain may assign different scores to the same products while broadly agreeing on their relative creativity. Combining their judgements can yield more consistent scores than relying on any single rater [@amabile1982].
```

**References / citekeys:** `@amabile1982`.

**Verification task:** Check whether Amabile (1982) discusses agreement in relative ordering versus absolute scores and aggregation. The first sentence is a methodological possibility, not a claim that raters generally agree in rank. If empirical evidence is intended, identify a direct source. Check whether aggregation improves consistency under the relevant assumptions.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

### How many ratings are enough?

#### B01 — High priority

**Location:** Paragraph 1, line 9.

**Statement(s) to verify (verbatim):**

```markdown
As @amabile1982 noted, the reliability of an aggregated rating depends on both the correspondence between individual raters and the number of raters contributing to the score. A large panel can thus yield a highly consistent aggregate despite considerable disagreement between individual raters. Cronbach's alpha, commonly used in CAT studies to quantify the consistency of aggregated ratings, reflects this dependence on panel size.
```

**References / citekeys:** `@amabile1982`.

**Verification task:** Amabile (1982): locate the discussion of inter-rater correspondence, panel size and reliability of aggregate ratings. Check CAT use of Cronbach’s alpha and the conditions under which increasing panel size increases it (e.g. positive mean inter-rater covariance/correlation). Distinguish consistency from absolute agreement; do not imply that alpha necessarily grows with arbitrary additional raters.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### B02 — High priority

**Location:** Paragraph 1, line 9.

**Statement(s) to verify (verbatim):**

```markdown
Moreover, consistency does not establish the validity of the resulting scores: @kaufman2008a reported an alpha of .94 for a panel of 106 novices judging poems, although their aggregated judgements correlated only .22 with those of experts.
```

**References / citekeys:** `@kaufman2008a`.

**Verification task:** Kaufman et al. (2008a): verify product (poems), 106 novices, alpha .94, expert comparison r = .22, whether these are pooled panel estimates, and type of correlation. Convergence with expert judgements is evidence about one aspect of validity, not a complete validity test.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### B03 — Standard priority

**Location:** Paragraph 1, line 9.

**Statement(s) to verify (verbatim):**

```markdown
The distinction between agreement, aggregate consistency and the precision of the scores used in subsequent analyses is therefore important when designing creativity assessments [@cseh2019; @stefanic2015; @barth2021].
```

**References / citekeys:** `@cseh2019`, `@stefanic2015`, `@barth2021`.

**Verification task:** Check Cseh & Jeffries (2019), Stefanic & Randles (2015; confirm exact bibliographic identity), and Barth et al. (2021) separately for their treatment of consistency versus agreement. The distinction between obtained-score precision and aggregate consistency is also the present paper’s synthesis; do not imply every source discusses all three quantities.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### B04 — High priority

**Location:** Paragraph 2, line 11.

**Statement(s) to verify (verbatim):**

```markdown
While five to ten raters are commonly recommended for the CAT [@kaufman2008], a review of 84 studies of subjective creativity assessment found considerable variation in the domains, rater populations and scales employed, with panel sizes ranging from two to 850 [@long2022].
```

**References / citekeys:** `@kaufman2008`, `@long2022`.

**Verification task:** Kaufman et al. (2008): verify exact recommended range and whether it is normative advice, a typical practice or an empirical result, and applicability to CAT. Long (2022; verify authors): confirm 84 studies, inclusion criteria, unit of counting (studies vs assessments), range 2–850 and diversity of domains, scales and rater populations.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### B05 — High priority

**Location:** Paragraph 2, line 11.

**Statement(s) to verify (verbatim):**

```markdown
Generalizability studies have shown that relatively few raters may suffice when assessing individuals across divergent-thinking responses [@silvia2008] or captions [@kaufman2007], but the number of tasks [@hass2018; @vanhooijdonk2022] and the nature of those tasks [@long2015] also influence the reliability of person-level scores.
```

**References / citekeys:** `@silvia2008`, `@kaufman2007`, `@hass2018`, `@vanhooijdonk2022`, `@long2015`.

**Verification task:** Silvia et al. (2008): verify the measurement object (person across DT responses), reliability coefficient and number of raters/tasks. Kaufman et al. (2007): verify captions, person-level score, relative/absolute coefficients. Hass et al. (2018) and van Hooijdonk et al. (2022): confirm the role of number of tasks and person-by-task variance. Long et al. (2015): verify science task comparison and whether task nature changes projected reliability. Confirm these are person-level, not individual-response benchmarks.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### B06 — High priority

**Location:** Paragraph 2, line 11.

**Statement(s) to verify (verbatim):**

```markdown
Studies concerned with the assessment of individual products have reported different requirements, depending on the products and raters: panels of ten novices did not achieve the consistency of expert panels for poems [@kaufman2008a] or for short stories and engineering designs [@kaufman2013], while studies of non-expert judgements suggested seven or more raters for fashion outfits [@barth2021] and ten to fifteen for design products [@terai2026].
```

**References / citekeys:** `@kaufman2008a`, `@kaufman2013`, `@barth2021`, `@terai2026`.

**Verification task:** Kaufman et al. (2008a): ten novice judges versus experts for poems; Kaufman et al. (2013): ten novices versus experts for short stories and engineering designs. Check the criterion, panel size and whether “did not achieve” is justified in each case. Barth et al. (2021): fashion outfits, non-expert panel, seven or more ratings, criterion and exact conclusion. Terai et al. (2026): verify exact bibliographic record/publication status, design-product type, non-expert status, 10–15 range and criterion. Do not equate ratings per product with total panel size unless assignment was fully crossed.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### B07 — High priority

**Location:** Paragraph 3, line 13.

**Statement(s) to verify (verbatim):**

```markdown
More recently, @forthmann2025 used a model-based simulation to investigate the number of ratings needed to score individual alternate-uses responses in incomplete rating designs. Four ratings per response were sufficient, on average, to exceed a correlation of .80 between estimated and simulated true scores. This criterion corresponds to a squared correlation of .64, which the authors define as reliability, rather than a reliability of .80 [-@forthmann2025, p. 7].
```

**References / citekeys:** `@forthmann2025`.

**Verification task:** Forthmann et al. (2025): check the model, simulation design, measurement object, criterion and reported crossing at four (and not three) ratings. Inspect cited p. 7 for the exact definition of reliability, and verify whether the threshold is r > .80 or r² > .80, whether it is averaged over simulations, and how the true latent scores are obtained. The arithmetic .80² = .64 is correct; verify the interpretation in the paper. Do not label the criterion less strict than this manuscript’s empirical marginal reliability without a like-for-like comparison.

**Note:** The cited p. 7 is the only explicit source-page locator supplied in the final Introduction; check pagination against the actual version in the bibliography.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### B08 — High priority

**Location:** Paragraph 3, line 13.

**Statement(s) to verify (verbatim):**

```markdown
As these studies illustrate, published recommendations concern different objects of measurement, rater populations and reliability criteria (see @tbl-rater-number-literature in the supplement). In particular, evidence on the reliability of person-level scores aggregated across several responses cannot be transferred directly to scores for individual products. Evidence on the number of ratings needed must therefore be relevant to the products and rating procedures under investigation [@cseh2019; @vanhooijdonk2022].
```

**References / citekeys:** `@cseh2019`, `@vanhooijdonk2022`.

**Verification task:** Verify Cseh & Jeffries (2019) identify required rater numbers as an open issue; van Hooijdonk et al. (2022) support procedure-specific design calibration. Check the supplementary table against primary sources and make explicit which entries are person-level versus product-level. The transferability statement is an inference from differing estimands/designs, not an empirical demonstration of a cross-domain difference.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

### Assessing situated creative actions

#### C01 — Critical priority

**Location:** Paragraph 1, line 17.

**Statement(s) to verify (verbatim):**

```markdown
Much of the available evidence on rating design concerns verbal products, including divergent-thinking responses [@silvia2008; @forthmann2025], poems [@kaufman2008a], short stories [@kaufman2013] and captions [@kaufman2007], or relatively static nonverbal products, including collages [@amabile1982], engineering designs [@kaufman2013] and fashion outfits [@barth2021].
```

**References / citekeys:** `@silvia2008`, `@forthmann2025`, `@kaufman2008a`, `@kaufman2013`, `@kaufman2007`, `@amabile1982`, `@barth2021`.

**Verification task:** Check each product–citation pairing: Silvia (2008) and Forthmann (2025), DT responses; Kaufman (2008a), poems; Kaufman (2013), short stories and engineering designs; Kaufman (2007), captions; Amabile (1982), collages; Barth (2021), fashion outfits. Verify that each source actually addresses rating-design requirements or relevant reliability evidence. The word “Much” is a literature-level synthesis: check breadth of search and counterexamples; individual examples alone do not establish prevalence.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### C02 — High priority

**Location:** Paragraph 1, line 17.

**Statement(s) to verify (verbatim):**

```markdown
Creativity assessment beyond verbal and static products is nevertheless well established. The CAT and related procedures have been applied to musical compositions [@hickey2001; @stefanic2015] and group musical performances [@stefanic2015], drawings [@dollinger2005] and video-recorded choreographies [@clements2018].
```

**References / citekeys:** `@hickey2001`, `@stefanic2015`, `@dollinger2005`, `@clements2018`.

**Verification task:** Hickey (2001): verify musical compositions, age group and CAT procedure. Stefanic & Randles (2015; confirm bibliographic identity): verify musical compositions and group musical performances separately. Dollinger & Shafran (2005): verify drawings and whether modified CAT or related procedure. Clements et al. (2018): verify video-recorded choreography, judged product/task and online assessment if mentioned elsewhere. These were explicitly flagged in the original Introduction as requiring full-text verification.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### C03 — Critical priority

**Location:** Paragraph 1, line 17.

**Statement(s) to verify (verbatim):**

```markdown
What remains less well understood is how to design reliable assessments of individual creative actions produced in response to changing constraints in dynamic, time-constrained environments. Football provides a particularly relevant setting in which to investigate this problem.
```

**References / citekeys:** No direct citation in this passage; see related sources below..

**Verification task:** Search beyond cited exemplars for reliability/rater-number calibration of individual dynamic actions (dance improvisation, live music improvisation, sport, embodied performance, interactive tasks). Distinguish evidence that creativity has been rated from evidence that the required number of ratings was empirically calibrated. This is the broad substantive novelty claim; qualify scope if counterexamples exist.

**Note:** C01–C02 plus C07–C08 are starting points, not proof of absence.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### C04 — High priority

**Location:** Paragraph 2, line 19.

**Statement(s) to verify (verbatim):**

```markdown
Creative motor actions emerge from the interaction of performers with their environment [@orth2017; @vaughan2019; @rasmussen2019]. In competitive football, this environment is constantly changing: players generate and select action options under time constraints and must process substantial amounts of information within a short period [@raab2007; @memmert2011b].
```

**References / citekeys:** `@orth2017`, `@vaughan2019`, `@rasmussen2019`, `@raab2007`, `@memmert2011b`.

**Verification task:** Orth et al. (2017), Vaughan et al. (2019), Rasmussen et al. (2019): check ecological/situated account of creative motor action and applicability to the football setting. Raab (2007): verify time constraints, generation and selection of options in sport. Memmert (2011b): verify information processing/time constraints in competitive play. Distinguish conceptual arguments from empirical evidence.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### C05 — Standard priority

**Location:** Paragraph 2, line 19.

**Statement(s) to verify (verbatim):**

```markdown
An action's originality and effectiveness must consequently be interpreted in relation to the situation in which it was performed, including the positions and behaviour of teammates and opponents and the alternatives available to the player. When judging video footage, raters interpret the action in light of the context visible in the clip; the time pressure characterises the production of the action, not necessarily its assessment. Football actions thus combine characteristics that distinguish them from many of the products for which psychometric design recommendations have been established. Whether recommendations from those settings are transferable to such actions remains an empirical question.
```

**References / citekeys:** No direct citation in this passage; see related sources below..

**Verification task:** Verify the situational interpretation of originality and effectiveness against the ecological motor-creativity sources above. Check the actual video/stimulus procedure in Method for what raters could see (not necessarily every alternative or consequence). The passage is an argument for independent evaluation, not a claim that embodiment or time pressure causes lower reliability.

**Note:** Relevant nearby citations: `@orth2017`, `@vaughan2019`, `@rasmussen2019`, `@raab2007`, `@memmert2011b`.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### C06 — High priority

**Location:** Paragraph 3, line 21.

**Statement(s) to verify (verbatim):**

```markdown
Taxonomies of creativity assessment distinguish between the creative process (how creative outcomes are generated) and the creative product (the outcomes themselves) [@rhodes1961; @batey2012]. Divergent-thinking tasks typically assess creative potential by eliciting multiple ideas in response to a prompt [@reiterpalmon2019]. Although the ideas generated can themselves be evaluated as creative products, they do not necessarily tell us how creatively a person acts in a real situation. In sport, much research has operationalised creativity through divergent thinking [@safardilha2019], for example by asking players to generate solutions to video-based game situations [@memmert2013; @roca2018] or by assessing behaviour across controlled game tests [@memmert2010]. In a field experiment, @zahno2023 found that improvements in football-specific divergent thinking did not translate into more creative on-field actions, whereas motor-skill training yielded greater improvements in the creativity of executed actions. Independent judgements of actual behaviour therefore provide a way to investigate an aspect of creativity that cannot be assumed to be captured by idea-generation measures alone.
```

**References / citekeys:** `@rhodes1961`, `@batey2012`, `@reiterpalmon2019`, `@safardilha2019`, `@memmert2013`, `@roca2018`, `@memmert2010`, `@zahno2023`.

**Verification task:** Rhodes (1961) and Batey (2012): verify process/product definitions and taxonomy; avoid treating all DT scores as process measures. Reiter-Palmon et al. (2019): confirm creative potential interpretation and idea elicitation. Safar-Dilha et al. (2019; verify exact bibliographic name): check scope of DT predominance in sport. Memmert (2013) and Roca (2018): verify video-based idea-generation methods and outputs, especially whether tasks involve verbal reports, actual movement, or both. Memmert (2010): confirm controlled game tests and what is scored. Zahno & Hossner (2023): check study design, training conditions, outcome definitions, statistical comparisons, and whether the findings support the contrast between gains in DT and executed-action creativity. Avoid interpreting a non-significant result as proof of no transfer.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### C07 — Critical priority

**Location:** Paragraph 4, line 23.

**Statement(s) to verify (verbatim):**

```markdown
Existing studies have used subjective ratings to assess creative football behaviour in match footage and competitive play [@kempe2018; @joode2023], as well as in controlled game situations [@memmert2010; @zahno2023; @zahno2024]. Several of these studies relied on small panels of coaches or trained raters and reported reliability for the particular panel employed [@kempe2018; @memmert2010; @joode2023; @zahno2023].
```

**References / citekeys:** `@kempe2018`, `@joode2023`, `@memmert2010`, `@zahno2023`, `@zahno2024`.

**Verification task:** Kempe (2018), Joode (2023; verify bibliographic identity), Memmert (2010), Zahno (2023, 2024): for each, record unit of assessment (single action, player, match, test), competitive vs controlled context, judge expertise, panel size, ratings per action, assignment, agreement/reliability coefficient and reported values. Confirm which studies truly rated performed actions. Check that the second sentence applies to each of its cited studies; do not assume all used ICC or fully crossed designs.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### C08 — Critical priority

**Location:** Paragraph 4, line 23.

**Statement(s) to verify (verbatim):**

```markdown
To our knowledge, however, empirical evidence on the number of ratings required to obtain sufficiently precise scores for individual football actions is still lacking. Establishing such evidence would extend the psychometric basis of creativity assessment to a class of dynamic, embodied and situated creative products that has already been studied substantively but for which rating-design requirements remain poorly understood.
```

**References / citekeys:** No direct citation in this passage; see related sources below..

**Verification task:** Conduct a targeted literature search for football/soccer action-level creativity ratings and studies estimating reliability across varying numbers of raters (including G/D studies, resampling, IRT/JRT, Rasch, ICC/Spearman–Brown). Inspect references and forward citations of the studies in C07. Distinguish no located evidence from no existing evidence. Record databases, dates, terms and inclusion criteria. This is the paper’s central novelty claim. A prior study merely reporting reliability for a fixed panel does not automatically provide a ratings-per-action calibration.

**Note:** Related citations: `@kempe2018`, `@joode2023`, `@memmert2010`, `@zahno2023`, `@zahno2024`; also `@shin2025` (archived, player questionnaire rather than action ratings—verify).

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

### Rating design and rater differences

#### D01 — High priority

**Location:** Paragraph 1, line 27.

**Statement(s) to verify (verbatim):**

```markdown
In a sparse rating design, a pool of raters instead evaluates overlapping subsets of products, reducing individual workloads [for related approaches, see @primi2019; @forthmann2025; @goecke2024].
```

**References / citekeys:** `@primi2019`, `@forthmann2025`, `@goecke2024`.

**Verification task:** Check each source’s assignment mechanism and whether subsets overlapped, were planned-missing, and reduced actual or projected workload. Primi (2019) may concern severity-adjusted scoring and workload reduction rather than exactly the present pool design. Forthmann (2025) and Goecke (2024): distinguish observed rating assignment from simulations/design projections.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### D02 — Standard priority

**Location:** Paragraph 2, line 29.

**Statement(s) to verify (verbatim):**

```markdown
If raters differ in how leniently they judge creativity, actions rated by different subsets may receive different scores partly because of who evaluated them rather than because of differences in the underlying creativity of the actions [@primi2019; @myszkowski2019]. Raters may also differ in how they use the response categories and in how sharply their judgements differentiate between products of different creativity levels.
```

**References / citekeys:** `@primi2019`, `@myszkowski2019`.

**Verification task:** Primi (2019) and Myszkowski (2019): verify evidence or rationale for severity effects in incomplete ratings. Check whether category-use and discrimination differences are directly supported by these sources or should have an additional JRT citation. Severity confounding is possible, not inevitable, under heterogeneous subset composition.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### D03 — High priority

**Location:** Paragraph 3, line 31.

**Statement(s) to verify (verbatim):**

```markdown
Psychometric models for analysing ratings and accounting for rater differences are well established. These models differ in how flexibly they represent rater behaviour. Judge response theory [JRT; @myszkowski2019; @myszkowski2021] provides a framework for applying item response theory (IRT) to creativity judgements by treating raters as items and products as persons. Within the Rasch family, many-facet models allow rater severity to vary and can accommodate incomplete but connected rating designs [@linacre1989; @eckes2015].
```

**References / citekeys:** `@myszkowski2019`, `@myszkowski2021`, `@linacre1989`, `@eckes2015`.

**Verification task:** Myszkowski (2019, 2021): confirm JRT terminology and rater-as-item/product-as-person mapping; distinguish general IRT adaptation from a single specific model. Linacre (1989), Eckes (2015): check many-facet Rasch treatment of rater severity and linking/connectivity requirements; distinguish additive facet effects from rater-as-item parameterisation.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### D04 — High priority

**Location:** Paragraph 3, line 31.

**Statement(s) to verify (verbatim):**

```markdown
The rating-scale formulation [@andrich1978] assumes a common category structure, whereas the partial credit formulation [@masters1982] allows raters to differ in how they use response categories. Both formulations nevertheless assume that raters discriminate equally between products of different creativity levels. The generalized partial credit model [@muraki1992] relaxes this further constraint by allowing discrimination to vary across raters. An alternative with comparable flexibility is the graded response model [@samejima1969], which models cumulative response probabilities rather than the relative probabilities of adjacent categories.
```

**References / citekeys:** `@andrich1978`, `@masters1982`, `@muraki1992`, `@samejima1969`.

**Verification task:** Andrich (1978): shared category-step structure after location effects; Masters (1982): item/rater-specific steps, common discrimination; Muraki (1992): item/rater-specific discrimination in GPCM; Samejima (1969): cumulative probabilities for GRM. Verify bibliographic versions and match parameterisation/identification constraints to Method. RSM → PCM → GPCM is the nested adjacent-category sequence under matching parameterisations; GRM is not a further nested step. Avoid equating cumulative thresholds with adjacent-category steps.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### D05 — High priority

**Location:** Paragraph 3, line 31.

**Statement(s) to verify (verbatim):**

```markdown
Under this framework, the precision of a product score depends not only on the number of ratings but also on the measurement properties of the contributing raters. JRT has been applied to several creativity assessment settings [e.g., @barbot2023; @pellegrino2025; @myszkowski2025], including the planning of sparse rating designs [@forthmann2025; @goecke2024].
```

**References / citekeys:** `@barbot2023`, `@pellegrino2025`, `@myszkowski2025`, `@forthmann2025`, `@goecke2024`.

**Verification task:** Confirm score-specific information/precision under the selected IRT model; precision also depends on latent location and estimation approach. Barbot (2023): three-dimensional drawings (verify exact product); Pellegrino (2025): DT ratings; Myszkowski (2025): PISA creative-thinking rubric-coded responses and response-tree framework (verify details). Forthmann (2025) and Goecke (2024): model-based planning of sparse ratings, exact models and designs.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

#### D06 — High priority

**Location:** Paragraph 4, line 33.

**Statement(s) to verify (verbatim):**

```markdown
For example, @pellegrino2025 found that conventional and rater-adjusted scores were highly similar in a divergent-thinking assessment with high rater agreement. Comparing these progressively less constrained models can help establish whether relaxing the assumptions improves model fit and whether greater flexibility has practical consequences for the resulting scores [@myszkowski2021].
```

**References / citekeys:** `@pellegrino2025`, `@myszkowski2021`.

**Verification task:** Pellegrino et al. (2025): verify conventional and adjusted score definitions, reported association (archived version says correlations > .99), level of analysis, and authors’ explanation in terms of agreement. Myszkowski (2021): check support for comparing constraints and practical scoring consequences. A high score correlation need not imply absolute equality. Non-nested GRM vs GPCM comparisons must not be presented as nested likelihood-ratio tests.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

### The present study

#### E01 — High priority

**Location:** Paragraph 1, line 37.

**Statement(s) to verify (verbatim):**

```markdown
We use the term CAT-style ratings because the procedure was informed by the CAT but departed from some of its conventions and the raters' domain familiarity was not established (see Method).
```

**References / citekeys:** No direct citation in this passage; see related sources below..

**Verification task:** Verify conventional CAT requirements against Amabile (1982), Hennessey (2011), Kaufman (2024), and actual study instructions in Method → Overview, Raters and Rating procedure. Check whether displaying a definition is a departure; incomplete assignment is not necessarily incompatible with CAT. Do not imply expertise was absent when domain familiarity was simply not established.

**Note:** Relevant keys: `@amabile1982`, `@hennessey2011`, `@kaufman2024`.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

## 3. Material preserved for later sections — additional checks

These claims are **not all present in the final Introduction**. They are retained because the relocation plan recommends considering them in the Discussion or supplementary table. Claim summaries are based on the proposed wording in `introduction_relocation_notes.md` or the original manuscript, rather than the accepted Introduction. Recheck before reinsertion.

### R01 — Forthmann et al. (2025)

**References:** `@forthmann2025`

**Location:** Relocation notes §2.3 and §2.5; Discussion → RQ1; Supplement → Published figures on the number of raters.

**Claim to check (summary):** 3,236 alternate-uses responses from 209 participants, each evaluated by three raters; GPCM-based simulation; four ratings exceeded a target correlation of .80 on average, three did not.

**Verification task:** Verify sample counts, observed rating assignment, model and threshold; see B07. Check source p. 7 and simulation results. The original Discussion calls the target “less strict”; avoid that comparative assertion without matched estimators.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

### R02 — Goecke et al. (2024)

**References:** `@goecke2024`

**Location:** Relocation notes §2.4 and §2.5; proposed Discussion → RQ1 and supplement.

**Claim to check (summary):** 40 raters; four ratings per response for half of the responses; planned average reliability .822 under GPCM; empirical reliability .742 under better-fitting GRM.

**Verification task:** Verify exact allocation for both halves, planned and obtained reliability definitions, model selection, scientific-creativity task and whether figures are comparable. Do not attribute discrepancy solely to scoring model.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

### R03 — Primi et al. (2019)

**References:** `@primi2019`

**Location:** Relocation notes §3.2; optional Discussion → RQ1/RQ2.

**Claim to check (summary):** Rater workload could be cut by about a third with severity-adjusted scores.

**Verification task:** Verify exact percentage, comparison, design, performance/reliability criterion and whether the reduction was observed or projected. Do not generalise this savings estimate to the present study.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

### R04 — Pellegrino et al. (2025)

**References:** `@pellegrino2025`

**Location:** Relocation notes §3.3; Discussion → RQ3.

**Claim to check (summary):** Correlations above .99 between conventional and rater-adjusted scores, attributed to high rater agreement.

**Verification task:** Check exact correlation, scores, unit and attribution; see D06.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

### R05 — Sport panel studies

**References:** `@kempe2018`, `@memmert2010`, `@joode2023`, `@zahno2023`, `@roca2018`

**Location:** Relocation notes §3.1; optional Discussion → Implications for assessing creative actions.

**Claim to check (summary):** Three to five coaches or trained experts; ICC reporting; five experts rated every action in Zahno & Hossner (2023).

**Verification task:** Verify each study separately. Check whether Roca (2018) is an idea-generation rather than performed-action study; do not cite it as executed-action evidence without confirmation.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

### R06 — Shin (2025)

**References:** `@shin2025`

**Location:** Archived Introduction in relocation notes Appendix A; optional methodological context.

**Claim to check (summary):** Rasch analysis of a coach-completed questionnaire rating players rather than individual actions.

**Verification task:** Verify measure, unit and model; do not claim no sport JRT research exists without a broader search.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

### R07 — Historical/optional background

**References:** `@acar2023`, `@acar2024`, `@saidmetwaly2017b`, `@barbot2019b`, `@myford2004`

**Location:** Archived original Introduction; not recommended for automatic reinsertion.

**Claim to check (summary):** Acar (2023, 2024) as precedents for verbal/static creativity assessment; classical scoring as the default; taxonomy of assessment; equal-discrimination restrictions and misfit.

**Verification task:** Resolve exact bibliography entries first (particularly Acar and the two Barbot 2019 records). Verify claims only if retained elsewhere; broad prevalence claims need contemporary evidence. Do not silently restore these citations to the Introduction.

- [ ] Checked — evidence locator(s): ___; verdict: ___; revision if needed: ___

### R08 — Supplementary benchmark table

**Location:** Original manuscript, Supplementary Material → Published figures on the number of raters, lines 356–376; identifier `tbl-rater-number-literature`.

Verify every numerical entry against the original publication, including figures condensed out of the Introduction. The table below is reproduced from the original manuscript, not independently checked. The Forthmann and Goecke rows proposed in the relocation notes are covered in R01–R02.

```markdown
## Published figures on the number of raters {.unnumbered}

The figures summarised in the Introduction (How many raters are enough is conditional) are listed by study in @tbl-rater-number-literature. They refer to different objects, rater populations and criteria and are not directly comparable.

| Study | Product or material | Raters | Criterion | Reported figure |
|---------------|---------------|---------------|---------------|---------------|
| @long2022 | Review of 84 studies of subjective creativity assessment | Panels of the reviewed studies | — | Number of raters: median 11, mean 47, range 2–850 |
| @silvia2008 | Short divergent-thinking responses (person level) | D-study projection | Relative generalizability coefficient of .80 | Two or three raters exceeded .80 |
| @kaufman2007 | Captions (person level) | D-study projection | Relative and absolute coefficients of .80 | Five raters with 15 captions |
| @hass2018 | Divergent-thinking responses, two alternative-uses and two consequences items, analysed by task family (person level) | Three lay raters (MTurk); D-study projection to one to 10 raters and one to 10 items | Relative generalizability coefficient of .80; the absolute (dependability) coefficient is also reported | With two items, no number of raters up to 10 reached .80 (person-by-item variance 20.4% and 14.2%); with three raters, four alternative-uses items or at least eight consequences items did. Rater main effects (26.6% and 56.9% of the variance) enter only the absolute coefficient, which stayed below .80 in every design |
| @vanhooijdonk2022 | Creative problem-solving tasks (person level) | Two trained raters | Relative coefficient of .70 | Five tasks for originality and completeness, three for practicality; absolute decisions required more tasks, more raters or both |
| @long2015 | Two science tasks (person level) | D-study projection | Coefficients of about .70 | About five raters on the earth task, only about 10 on the water task |
| @kaufman2008a | Poems | 10 novices (Spearman–Brown projection) and 10 expert poets | Cronbach's alpha | .58 for 10 novices against .83 for 10 expert poets |
| @kaufman2013 | Short stories | 100 random panels of 10 novices; 10 expert writers | Cronbach's alpha | Novice panels .53 on average (range .35–.75) against .93 for the experts; novice panels correlated .56 with the experts |
| @kaufman2013 | Five engineering designs | Random panels of 10 novices; 15 professional engineers | Cronbach's alpha | Novice panels .66 on average against .86 for the engineers |
| @barth2021 | Fashion outfits | Non-experts | Inter-rater and test–retest intraclass correlations of .70 | Seven or more raters to exceed .70 consistently |
| @terai2026 | Design products | Undergraduates | Test–retest intraclass correlation of .70 | 10–15 raters for creativity ratings; 15–20 for composite indices |
| @kaufman2008 | General recommendation | — | — | Five to 10 raters |

: Published figures on the number of raters in creativity assessment, by study. Objects, rater populations and criteria differ, so the figures are not directly comparable. {#tbl-rater-number-literature}
```

- [ ] Table checked study by study (unit, panel size, task count, criterion, numerical estimate).
- [ ] Resolve cross-reference when rendering full manuscript; update old subsection heading in the supplement and Discussion.

## 4. Reference index — all citation keys in the final Introduction

The final Introduction contains 53 unique literature citation keys (excluding the supplementary-table cross-reference). Every key is mapped to at least one check above. Use the existing BibTeX entries as the authoritative reference identities; the check IDs link the references to exact manuscript passages.

| Citekey | Verification check(s) |
|---|---|
| `@amabile1982` | A02, A03, B01, C01, E01 |
| `@andrich1978` | D04 |
| `@barbot2019` | A01 |
| `@barbot2023` | D05 |
| `@barth2021` | B03, B06, C01 |
| `@batey2012` | C06 |
| `@clements2018` | C02 |
| `@cseh2019` | B03, B08 |
| `@dollinger2005` | C02 |
| `@eckes2015` | D03 |
| `@forthmann2025` | B07, C01, D01, D05 |
| `@goecke2024` | D01, D05 |
| `@hass2018` | B05 |
| `@hennessey2011` | A02, E01 |
| `@hickey2001` | C02 |
| `@joode2023` | C07, C08 |
| `@kaufman2007` | B05, C01 |
| `@kaufman2008` | B04 |
| `@kaufman2008a` | B02, B06, C01 |
| `@kaufman2013` | B06, C01 |
| `@kaufman2024` | A02, E01 |
| `@kempe2018` | C07, C08 |
| `@linacre1989` | D03 |
| `@long2015` | B05 |
| `@long2022` | B04 |
| `@masters1982` | D04 |
| `@memmert2010` | C06, C07, C08 |
| `@memmert2011b` | C04, C05 |
| `@memmert2013` | C06 |
| `@muraki1992` | D04 |
| `@myszkowski2019` | D02, D03 |
| `@myszkowski2021` | D03, D06 |
| `@myszkowski2025` | D05 |
| `@orth2017` | C04, C05 |
| `@paca2019` | A02 |
| `@pellegrino2025` | D05, D06 |
| `@primi2019` | D01, D02 |
| `@raab2007` | C04, C05 |
| `@rasmussen2019` | C04, C05 |
| `@reiterpalmon2019` | C06 |
| `@rhodes1961` | C06 |
| `@roca2018` | C06 |
| `@runco2012` | A01 |
| `@safardilha2019` | C06 |
| `@samejima1969` | D04 |
| `@silvia2008` | B05, C01 |
| `@stefanic2015` | B03, C02 |
| `@stein1953` | A01 |
| `@terai2026` | B06 |
| `@vanhooijdonk2022` | B05, B08 |
| `@vaughan2019` | C04, C05 |
| `@zahno2023` | C06, C07, C08 |
| `@zahno2024` | C07, C08 |

## 5. Suggested verification record

Copy this template for each reference/claim pair. A reference supporting several statements may require multiple evidence locators.

```markdown
- Check ID:
- Citekey:
- Full reference (from BibTeX, verified against publication):
- DOI / stable URL:
- Exact manuscript claim:
- Source page / section / table / figure:
- Supporting evidence (short quotation or paraphrase):
- Verdict: supported / partially supported / unsupported / not located
- Reason / caveat:
- Proposed wording (if needed):
- Date checked:
```

**Additional internal checks (not literature verification):** Confirm sample counts (10,856 ratings; 3,843 actions; 34 raters), design connectivity, wording of exploratory aims, and actual rating instructions against the latest Method/Results and analysis outputs. The notebooks and updated full manuscript are not available for this checklist. No manuscript changes have been made.
