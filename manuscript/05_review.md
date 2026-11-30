# Review for The Journal of Creative Behavior (round of 2026-11-30)

Basis: `manuscript/_review_work/final_state.qmd` (tracked changes accepted; line numbers "L<n>" refer to that file). Numbers were checked against `03_findings.md` only for internal consistency between passages; they were not re-derived. Literature checked against local PDFs this round: long2022 (p. 1414, Table 3), kaufman2008a (p. 174), long2015 (Table 3, p. 18), zahno2023 (p. 211), zahno2024 (pp. 1–2). Visible markers are treated as intentional, not as defects. The CONFIRM markers are judged on their wording (verdicts in Major 7).

## 1. Summary assessment

**Major revision. Not yet submittable.** Two things block submission. First, the author facts in the Method are missing, and the open-science deposit and required statements do not exist yet. Second, the paper is too long: about 12,200 words of main text plus about 105 references (roughly 3,500 words) comes to some 15,500 words against JCB's hard limit of 12,000 including references.

On substance, the estimand argument holds, and the November review's structural points have mostly been dealt with. The data update has weakened three supports of the argument, though, and the text has not yet absorbed this:

1. BIC now clearly favours the rating-scale model (M1) over the scoring model (GRM), by 149.4.
2. The two raters just above the 15-ratings cut-off (R37 with 21 ratings, R38 with 17) are among the least precisely estimated. R37 also contributes the largest share of panel information. That share feeds the full-panel reliability and the projection that gives "four".
3. Agreement between the raw mean and the GRM score no longer changes in a consistent direction with the number of ratings. The CONFIRM passages that try to rescue an interpretation of this overreach.

The abstract also states a conditionality on the model that the paper explicitly says it has not examined.

## 2. Status of the 23 Nov review

| Item | Status | Where now | What remains |
|---|---|---|---|
| Major 1: abstract vs Discussion | Partly | L22 | Opening is still a question. The new last sentence ("therefore conditional on the rater pool, scale, model …") claims a model dependence that L307 says was not examined. See §4. |
| Major 2: Forthmann like-for-like | Resolved for this round | L277 (sentence plus ANALYSIS PENDING) | The analysis itself (pending #1). |
| Major 3: long2022 contradiction | Resolved | L67 | "Median 11, mean 47" matches Long & Wang (2022, p. 1414). New mismatch in the same paragraph: see Major 5. |
| Major 4: length | Open, now critical | whole text | Most of the proposed Discussion cuts were made, but the total grew. See §5. |
| Major 5: validity scope, Method markers | Partly | L113, L342 done | FI-2, FI-21 and FI-31 are still open (author). Technical/aesthetic overlap is Decision 5. |
| Major 6: football panels overreach | Resolved | L307 | — |
| Major 7: "gap belongs to the design" | Partly | L273, L358 | The Conclusion is now hedged ("Under the fitted model"). L273's "not of the raters" needs the R37 qualification (Major 2). |
| Major 8: two taxonomies | Resolved | L63 | — |
| Minor 1: narrative citations | Resolved | L99, L303 | — |
| Minor 2: Zahno ICC | Obsolete | L81 | Figure removed. "Five experts each rated every action" is confirmed (zahno2023, p. 211). |
| Minor 3: "already rate actions" | Resolved | L81 | — |
| Minor 4: zahno2024 clause | Partly | L77 | Integrated into the list, but mis-described (Major 5). |
| Minor 5: forward reference to the criterion | Resolved | L69 | — |
| Minor 6: Primi ranges | Resolved | L285 | Numbers removed and caveat kept. |
| Minor 7: citation stacks | Resolved | L79, L81 | — |
| Minor 8: JRT paragraph | Resolved | L93–99 | PISA and shin2025 are gone. |
| Minor 9: callout | Open | L309–316 | Convert (minor 6). |
| Minor 10: numerals | Resolved | — | APA-consistent. |
| Minor 11: "large panel" | Resolved | L269 | — |
| Minor 12: change-log counts | Obsolete | — | Process record, not manuscript. |
| Decision 1: ".64" clause | Resolved | L69 | Derivation and page given. |
| Decision 2: Discussion opening length | Resolved | L269 (~156 words) | First and last sentences: minor 8 and Major 4. |
| Decision 3: abstract amended | Partly | L22 | "CAT-style" added. New specification in §4. |
| Decision 4: spelling | Decided (British) | — | Residual items in §6. |
| Decision 5: PISA | Resolved | L57 only, spelled out | — |
| Decision 6: sixth pending marker | Resolved | L277 | — |
| Decision 7: ladder or callout | Resolved | L309 | Callout kept. |
| Decision 8: literature table | Open | L67 | Now Decision 3 below. |
| Decision 9: validity sentence; technical/aesthetic overlap | Partly | L113, L342 | Overlap question is Decision 5 below. |

§6 checklist of the brief: items 3 (Pellegrino, two VERIFY flags) and 7 (literature statements, Major 5) are still partial. All other items pass.

## 3. Issues to fix in this round

### Major

**1. The scoring model is now chosen against a clear BIC preference, and the text still argues from fit.**
- **Where:** L165, L251, L297, L346, L358; abstract.
- **Problem:** L165 justifies the GRM partly by its lowest AIC and SABIC ("It also had …"). On BIC the GRM is 149.4 behind M1, which by any convention is decisive. L297 then says BIC "did not" reject the constraints. In fact BIC *preferred* the constrained model at each step for which a difference is printed: M1 over M2 by 161.3, and M1 over the GRM by 149.4. A referee will ask why every headline number (.706, .978, "four") comes from a model the more conservative criterion rejects.
- **Fix:**
  - (a) L165: present the GRM as an a priori choice. Give the reasons: the JRT standard for creativity ratings; ordered thresholds by construction; a cumulative link for a unipolar scale; rater-specific discrimination is what RQ2 is about. Move the information criteria into a separate sentence that states the disagreement neutrally: lowest AIC and SABIC, but 149.4 above M1 on BIC.
  - (b) L297: replace "whereas BIC did not" with "whereas BIC preferred the constrained models". Keep the ordering sentence.
  - (c) RQ1 Discussion (L279, design paragraph): add one clause that "four" is specific to the GRM. The empirical reliability of the obtained scores was lower under M1 (.672; L263), and k under the constrained models has not been simulated (pending #4). This also justifies the existing marker at L307.
  - (d) FI-36: the printed log-likelihoods, parameter counts and BIC values of M1 (sirt) and the GRM (mirt) look consistent with the same penalty n, the number of products. Confirm this in the notebook. If the two packages used different n, the cross-package ΔBIC is not interpretable and L251/L297 must say so.

**2. The raters just above the cut-off drive the panel-level figures, and the text does not say so.**
- **Where:** L151, L177, L185, L241, L245, L273, L285, L287, L313, L348.
- **Problem:**
  - R37 has 21 ratings, the highest discrimination (7.63, SE 5.69) and the largest information share (.143 [.020, .306]). R38 (17 ratings) has thresholds with SEs up to 1.63.
  - The full-panel reliability (.978) aggregates R37's information.
  - The projection draws raters with equal probability and treats their point estimates as known (L185). So R37 enters one in 34 draws with a = 7.63, and R26, the second least precise, enters as often.
  - L177 reports 170 rejected parameter draws (53 before the update). That signals a poor normal approximation for some rater parameters, very plausibly these raters. The author must check which raters caused the rejections before saying so.
  - Meanwhile L151 justifies the cut-off by saying fewer than 15 ratings "cannot be estimated reliably". L287 cites Reise and Yu (1990) for "several hundred responses per item", and by that standard most raters are underpowered.
  - The refit with the excluded raters (L207, L348) tests adding raters below the cut-off. It says nothing about the influence of the raters just above it.
- **Fix:**
  - (a) L151: rephrase the cut-off as a minimum for estimability, not for precision ("were not estimated, because …"). Add "parameters of retained raters near the cut-off are imprecise (see Limitations)".
  - (b) Limitation 5 (L348): add two or three sentences. Name R38 and R37 with their rating counts. Say that R37 has the largest discrimination and information share, each with very wide uncertainty. Say that the full-panel reliability and the projection use these point estimates as known, so that if R37's discrimination is overestimated, as its interval allows, both figures are overstated. Say that their influence was not examined (no refit or projection without them). Add R38 to the list of imprecise raters.
  - (c) L177: after "170 draws were rejected", add that the number of rejections indicates that the normal approximation is poor for some rater parameters, so the intervals are truncated as well as approximate. If the notebook shows which raters caused the rejections, name them.
  - (d) L273: qualify "not of the raters". The full-panel figure also depends on the estimated parameters of a few imprecisely estimated raters.
  - (e) L285: replace "Read literally, one rating by the most informative rater …" with a sentence that names R37 and its 21 ratings. The point is that the most informative rater on paper is the one with the fewest ratings but one, which is exactly why the shares are not a quality ranking.

**3. The raw-mean versus model comparisons are over-read.**
- **Where:** L257 (last sentence), L301, L303, L314.
- **Problem:**
  - (i) The CONFIRM sentences now make claims about how agreement varies with the number of ratings: "lowest with one rating by τ_b only", and "not only where actions had few ratings: … .802 against .813". The three groups differ in tie structure (seven possible raw means with one rating, many more with three or more) and in composition (3+ pools products with 3 to 14 ratings). A τ_b difference of .011, or a reversed-pair share of .092 against .068, cannot be read as a departure that grows or shrinks with the number of ratings. Neither trend is monotone anyway.
  - (ii) "The choice among the four models mattered little and … less than the choice between the GRM and the raw mean" (L301; callout point 5) compares Spearman's ρ over all products with τ_b within groups. τ_b is systematically lower than ρ on the same data. The text acknowledges this ("indicative"), but the contrast may be largely an artefact of the statistic, and it is repeated three times as a finding.
- **Fix:**
  - L257: delete the last two sentences ("Kendall's τ_b thus rose …" plus its CONFIRM). The table carries the values.
  - L301: delete the sentence starting "by τ_b, agreement with the raw mean was lowest with one rating" and its CONFIRM. Recast the paragraph's first sentence: the four models agreed closely (ρ .978–.996); raw means and GRM scores agreed at τ_b .772–.813 within groups; the two statistics are not comparable, so the size of the model-choice effect cannot be set against the raw-mean effect from these data.
  - L303: delete "and not only where actions had few ratings: …" and its CONFIRM. Keep "the constrained and flexible rater models ordered the actions very similarly".
  - Callout point 5: drop the comparative sentence. Keep "report how far its ordering departs from the raw mean" and "does not show that model-based scores are more accurate".
  - Whether to compute a like-for-like statistic is Decision 4.

**4. Conditionality the study did not test is stated as a result.**
- **Where:** L22 (last sentence), L99, L269, L358.
- **Problem:**
  - Abstract: "The required number of ratings is *therefore* conditional on the rater pool, scale, model and reliability criterion." The study used one pool and one scale, and model dependence of k is pending (L307 says so). Only the dependence on the criterion is shown.
  - L99 asks how much model assumptions change "the number of ratings recommended". The paper does not answer this.
  - L269 ends "the findings show why the design … should be calibrated".
  - L358 says requirements "had not been worked out", which is a stronger priority claim than L307's "We are not aware".
- **Fix:**
  - Abstract: see §4.
  - L99: delete "and the number of ratings recommended".
  - L269: delete the last sentence, or change "show why" to "illustrate why".
  - L358: change "had not been worked out" to "had not, to our knowledge, been calibrated".

**5. Literature statements that do not match their sources, plus the stale rater count.**
- **Where:** L67, L77, L105.
- **Problems and fixes:**
  - **L67, long2015.** "On two science tasks dependability was acceptable only with about 10 raters." Long & Pang (2015, Table 3) report that coefficients reached about .70 with 5 raters on the earth task and only with about 10 on the water task. Restate the sentence with the two tasks distinguished.
  - **L67, first REVIEW marker (poems).** Kaufman et al. (2008, p. 174) give alpha = .832 for the 10 expert poets. Add "against .83 for 10 expert poets" after ".58". Note that their own Spearman–Brown value for experts is .804; use the raw .83 for 10 experts. Then remove the marker.
  - **L67, second REVIEW marker (.56).** Take the correlation out of the alpha series: "…against .93 for 10 expert writers and .86 for 15 professional engineers; 10-novice panels also correlated only .56 with the experts on stories [@kaufman2013]". Then remove the marker.
  - **L67, last sentence.** "Reported panels run from two to 134 [@cseh2019]" sits next to Long & Wang, whose range is 2 to 850 (p. 1414). Either cite Long & Wang's range or delete the clause.
  - **L77, zahno2024.** Zahno (2024) rated on-field actions in representative game situations within club training (CAT), not "competition footage and match play". Move `@zahno2024` to the "on-field game situation" clause with zahno2023, and pluralise. Optionally add it to the L81 list of panel studies: its finding of no correlation between divergent thinking and on-field creativity supports L81's argument.
  - **L105.** Change "25 raters" to "34 raters" and remove the UPDATE marker.

**6. Length.** See §5. Without the cuts, the manuscript is returned at screening.

**7. Verdicts on the CONFIRM markers** (the author still has to confirm each one; these are the reviewer's recommendations).

| Line | Verdict |
|---|---|
| L165 | Keep the numbers; restructure the justification per Major 1. |
| L207 | Accept. |
| L219 | Accept. |
| L251 | Accept. |
| L257 | Cut the summary sentence (Major 3). |
| L275 | Accept, but shorten to "from three ratings on, the observed means lay mostly at or below the simulated range (see Results)". The exception list belongs in the Results. |
| L285 and L313 | Reword. The ordering skips R35 (91 ratings, SE 0.77), which lies between R27 (0.81) and R30 (0.67), so "ahead of raters with 47 ratings (R27, 0.81; R30, 0.67)" misrepresents the order. Drop R30. The SE of a also grows with a itself: R26's large SE goes with the second-highest a (4.74), so it is not only a matter of rating count. Say "precision depended on the size of the discrimination and on the rater's links, not only on the number of ratings". In the callout, keep only the instruction and "these data give no minimum number of ratings per rater". |
| L297 | Reword (Major 1b). |
| L299 | Cut the rater-by-rater pairing. "Two of three" and "one of two" from cherry-picked cut points is anecdote. Keep two sentences: the flexible models parameterise differences that Rasch-family models register only as misfit (M3 a spanned 0.302 to 6.343); the M1 fit values give only partial support (tables). |
| L301, L303 | Cut (Major 3). |
| L348 | Accept, and add R38 and the Major 2 sentences. |

### Minor

1. **Spacing.** L59: space before the full stop after the citation. L67: " [@vanhooijdonk2022] ," has a stray space. L73 starts with a space.
2. **L173, "about 90%" (AUTHOR marker).** Replace with "most cells (the matrix fill was .083; see Data preparation and final data)". This avoids a hard-coded figure; then remove the marker.
3. **FI-4 appears five times** (L145, L215, L275, L312, L344). Keep it in the Method (L145) and delete the duplicates in L275 and L344. L215 and L312 can point back to the Method.
4. **L346.** Delete "with R02 in three of the 10 pairs listed" and the sentence restating the model comparison ("The model comparison is not clear-cut either …"), which duplicates L297. Keep the reference to the approximate M1–M2 test.
5. **L255: unordered steps.** Thirteen (M2) and 14 (M3) raters had unordered steps, and this is not discussed anywhere. Add one clause to Limitation 4: unordered steps in adjacent-category models are frequent when upper categories are rarely used (category 7 received 181 ratings), and they bear on the scale, which is not analysed. Mark it for author confirmation.
6. **Callout (L309–316).** Convert to a numbered list under a run-in heading, for docx submission. Strip the numbers from points 1, 2 and 4 (each is stated two or three times elsewhere) and point to the tables. Delete point 6, which repeats L307 and Limitation 1.
7. **L352.** The list of planned analyses omits the Forthmann-criterion analysis (pending #1). Either list all five briefly or write "among the planned analyses are …".
8. **L269, first sentence.** It still sets up a contrast with "a verbal idea or a static artefact" that the study cannot answer (Limitation 1). Reword to what the study examined: the reliability of creativity ratings of football actions in a sparse design.
9. **L289 (Hickey/Clements).** The paragraph rests on two unverified sources and gives no values. Reduce it to one sentence appended to L287, keeping the VERIFY marker. The final clause, "they do not show that football experts would rate more reliably", can go: Limitation 2 covers it.
10. **L291.** "Rater expertise was not analysed" is the third occurrence (also L113 and L342). Delete it here.
11. **L285.** The comparison with Primi et al. compares logit spans across models with different latent variances (M1's was estimated at 1.025). Keep the existing caveat; do not add numbers.
12. **R26.** Optional, for the author: R26 combines the second-highest discrimination, the lowest GRM infit (0.278) and membership of two of the three most extreme flagged Q3 pairs (with R02 and R04). One clause in Limitation 4 could note that its high discrimination may partly reflect local dependence. This is interpretive and must be marked for confirmation.

## 4. Abstract

**Verdict on L22.** Not acceptable as it stands:
- It opens with a question.
- Its last sentence claims a dependence on model, pool and scale that was not tested (Major 4).
- "These findings distinguish agreement, aggregate consistency, and the precision …" is a meta-sentence.
- The numbers match the Results.
- Spelling is already British except "judgments" (see §6).
- At 229 words it is long. JCB uses unstructured abstracts. Confirm the limit in the author guidelines; aim for 200–220 words.

**Specification for the new abstract.** One paragraph, British spelling, no question, no citations. Make these claims in this order:

1. **Problem (one sentence, declarative).** The creativity of football actions is routinely judged by expert panels, but how many ratings each action needs, and what rater differences do to scores when different raters rate different actions, has not been calibrated.
2. **Data (one sentence).** 10,856 CAT-style creativity ratings of 3,843 actions by 34 raters on a 7-point scale, in a sparse but connected design (median of two ratings per action).
3. **Approach (one sentence).** Single-rating agreement and aggregate consistency compared with the reliability of judge response theory (JRT) scores from a graded response model; rater parameters estimated; constrained (Rasch-family) rater models compared.
4. **Indices (two sentences).** Krippendorff's ordinal α = .386. Pairwise Cronbach's α = .963 (19 raters; approximate). Empirical reliability of the scores actually obtained = .706, against .978 for a hypothetical full panel.
5. **Number of ratings (one sentence).** In simulations from the fitted model, with parameters treated as known, reliability rose from .516 with one rating to .829 with four, the smallest number reaching .80.
6. **Raters (one sentence).** Raters differed in severity, category use and discrimination, and several rater parameters were imprecise, especially for raters with few ratings.
7. **Models (one sentence).** Likelihood-ratio tests and AIC favoured the more flexible models, BIC the rating-scale model, and all rater models ordered the actions very similarly.
8. **Implication (one or two sentences).** Studies should report the reliability of the scores actually used alongside agreement and consistency. In sparse designs, the planning decision is the number of ratings per action and the linking of raters, not panel size. The figure of four holds for this rater pool, scale, model and criterion, and whether it transfers to other action products or rater pools is untested.

**Drop:**
- the opening question;
- "remain insufficiently calibrated" (replaced by claim 1);
- "These findings distinguish …";
- "is therefore conditional on … model";
- "benchmarks from other product domains cannot be assumed to transfer". Claim 8's last clause replaces it without implying a tested cross-domain difference.

## 5. Cut list

**Target.** About 12,200 words of main text plus about 3,500 of references is roughly 15,700. To land at or below 12,000 including references, cut about 3,300 words from the main text (to about 8,900) and prune the reference list to about 90 entries (about 600 words). Getting below 10,000 would additionally require moving most of the Method's technical detail to the Supporting Information (Decision 2). "Safe" means a duplicate whose content survives elsewhere. "Loses" means the content is removed or moved to the supplement.

| # | Lines | Cut | ~Words | Type |
|---|---|---|---|---|
| **Discussion** (target about −1,300 net) | | | | |
| D1 | L269 | Shorter first sentence (minor 8); delete last sentence | 30 | Safe |
| D2 | L273 | Delete from "Single ratings agreed at …" to "[@cseh2019]"; keep the final clause on which figure matters | 60 | Safe (L211, callout) |
| D3 | L275 | Reduce "Several readings …" to one sentence; delete FI-4; delete the last sentence (prior and precision differences, duplicated at L179 and L215) | 110 | Safe |
| D4 | L277 | Replace the material/scale/raters/model sentence with one clause; delete the football-panels sentence (duplicated at L81) | 90 | Safe |
| D5 | L279 | Replace the list of simulation assumptions with "under the simulation assumptions (see Method)" and re-point L344's back-reference; shorten the ".80 is pragmatic" passage to one clause | 90 | Safe |
| D6 | L287 | Delete "@primi2019 left such … research"; trim the Engelhard/Myford sentence | 50 | Loses little |
| D7 | L289 | Reduce to one sentence (minor 9) | 100 | Loses precedent detail |
| D8 | L291 | Reduce to two sentences: raters not interchangeable; no selection rule follows | 80 | Safe |
| D9 | L295–297 | Merge; delete the "Four things …" scaffolding | 40 | Safe |
| D10 | L299 | Reduce to two sentences (Major 7) | 100 | Loses weak detail |
| D11 | L301 | Major 3 deletions; delete the duplicated caveat on link function and τ_b | 150 | Safe/loses overclaim |
| D12 | L303 | Delete the CONFIRM clause; shorten the Pellegrino sentence | 70 | Safe |
| D13 | L307 | Delete the Cseh "open questions" clause (duplicated at L73) | 20 | Safe |
| D14 | Callout | Minor 6 | 140 | Safe |
| D15 | L326 | Trim to the calibration-set point and the marker | 40 | Loses little |
| D16 | L342 | Delete "Together with the definition … CAT-style throughout" (duplicated at L105 and L125) | 50 | Safe |
| D17 | L344 | Delete the random-allocation sentence (duplicated at L145) and FI-4 | 50 | Safe |
| D18 | L346 | Minor 4 | 60 | Safe |
| — | L273, L279, L348 | Additions for Majors 1 and 2 | −130 | — |
| **Method** (about −900; moved to the supplement where marked) | | | | |
| Me1 | L153 | Replace the category-by-rater enumeration with "Thirteen raters left at least one category unused (tbl-category-usage); R27 has an internal gap; thresholds are estimated only between used categories" | 110 | Safe (table) |
| Me2 | L159 | IRT background down to one sentence | 80 | Loses textbook content |
| Me3 | L163 | Trim software attributions (they stay at L199) | 40 | Safe |
| Me4 | L169 | df explanation to the note of tbl-lr-tests | 70 | Moved |
| Me5 | L173 | Keep the infit/outfit rule and one sentence each on S-X² and Q3; move the rest to the supplement | 130 | Moved |
| Me6 | L185–187 | Simulations: cut repetition between projection and top-up (seed, replications, "treated as known" twice; validation logic once) | 130 | Safe |
| Me7 | L141, L149, L177–181, L191, L195 | Trim justifications and repeated cross-references | 250 | Mostly safe |
| **Results** (about −420) | | | | |
| R1 | L207 | Drop the Q3 pair names (in the table) | 50 | Safe |
| R2 | L229 | Keep the ranges; drop the second-place raters and the category counts | 70 | Safe |
| R3 | L233 | Shorten the R14 example to one clause | 50 | Safe |
| R4 | L237, L241 | Drop the spacing examples and the second-tier discriminations | 70 | Safe (table) |
| R5 | L245 | Drop the θ-region detail beyond R06 | 60 | Safe (table) |
| R6 | L255 | Replace the M1 fit enumeration with the count and the extremes | 70 | Safe (table) |
| R7 | L257 | Major 3 deletion | 50 | Safe |
| **Introduction** (about −670) | | | | |
| I1 | L57, L59 | Trim WEF/OECD/sport triad and the Rhodes/Batey/Paca taxonomy to one sentence each | 90 | Loses framing |
| I2 | L67 | Compress to about 200 words (Decision 3) | 220 | Moved or lost |
| I3 | L79, L81 | Cut the second statement of the time-constraint point; compress the process-measures sentence | 130 | Safe |
| I4 | L93–99 | Cut the resampling/G-theory recap (already in L67) and one of the two JRT definitions | 140 | Safe |
| I5 | L107, L113 | Merge the gap sentence and the contributions sentence | 90 | Safe |

**References.** Pruning follows from the cuts. Likely candidates: wef2025, oecd2024, santos2016, batey2012, paca2019, acar2023/2024, lord1980, embretson2013, ayala2022, rasch1960, bond2020, preston2000, lozano2008, engelhard1994, myford2003, leckie2011, myford2009, patz2002, uto2020, storme2014 and saidmetwaly2017b. Check each against the cuts actually made.

## 6. British English

The abstract and body are already British (-ise forms, "analysed", "favoured", "behaviour", "artefact", "Programme"). Remaining items:

- **"judgment(s)"** at L22, L73, L77, L269, L307 and L342. Change to "judgement(s)" for consistency with the -ise house style. Leave quotations and titles unchanged.
- **"percent"** at L177 and L181 ("Ninety-five percent intervals"). Change to "Ninety-five per cent", or recast as "The 95% intervals …". Leave "percentile" unchanged.
- **"generalized"** (L69, L95, L99, L159, L163, L277, L350) and **"generalizability"** (L63, L67, L73, L93, L183, L279). Keep them as they are, as established technical names (generalized partial credit model, generalizability theory). Apply this consistently.
- **"soccer"** in the definition (L375) is a verbatim quotation. Keep it.

## 7. Decisions only the author can take

1. **Primary scoring model.** Recommendation: keep the GRM, justified a priori, and report the BIC preference for M1 openly (Major 1). *Consequence:* no numbers change, but "four" and .706 become explicitly GRM-specific. Switching to M1 would change every headline figure and require a re-run.
2. **Moving technical Method detail to the Supporting Information** (Me4, Me5 and further). Recommendation: yes. *Consequence:* the main text reaches the limit, and the Method relies on the supplement for diagnostics.
3. **L67 literature catalogue.** Recommendation: compress to about 200 words in the text and move the study-by-study figures into a supplementary table (study, object, criterion, figure). *Consequence:* about 220 words saved, and the non-comparability is visible, without adding a main-text display item.
4. **Two cheap additions to the pending list:** (a) refit and projection without R37 and R38 (could join pending #4b); (b) a like-for-like ordering statistic for raw mean against models (for example τ_b within groups for M1 against GRM, or ρ over all products for raw mean against GRM). Recommendation: add both. *Consequence:* two more ANALYSIS PENDING markers (L348 and L301) and an honest route to restore the claims cut under Majors 2 and 3.
5. **Technical correctness and aesthetic appeal** (collected, not analysed). Recommendation: keep them out of this paper, and state in L141 or L330 that discriminant analysis is reserved for a separate report. *Consequence:* JCB referees will likely still ask for it; the sentence pre-empts but does not answer the request.
6. **Title.** "How many ratings, and from whom" promises a "from whom" answer that L291 says is given "only in part". Recommendation: shorten, for example "How many ratings does a creative football action need? Reliability and rater differences in sparse creativity ratings". *Consequence:* the framing matches what the data deliver, and the title is about ten words shorter.

## 8. What this round cannot fix

- **Author facts (FILL IN):**
  - FI-1: larger project, ethics, consent, first pool;
  - FI-2: action selection, clips, matches;
  - FI-4: allocation, overlap, how k arose;
  - FI-6: software versions;
  - FI-9: pairwise-alpha raters and crossed-block raters;
  - FI-15: preregistration and data statement;
  - FI-21/FI-31: rater pools and expertise;
  - FI-22: non-recognition by rater;
  - FI-23: rationale for 15;
  - FI-32/FI-34: collection period and sessions;
  - FI-35: relative-rating instruction;
  - FI-36: BIC n;
  - AUTHOR markers: pool membership of R22 and R31–R38; the "90%" figure (minor 2 offers a wording);
  - ORCID of the second author.
- **Literature:** VERIFY flags for Hickey, Dollinger and Clements (L77, L289), Goecke (L97) and Pellegrino (L99, L303). No local full texts.
- **Analyses:** the five pending analyses (Forthmann criterion; matched classical/JRT by k; predictive raw mean vs JRT; k under model constraints and parameter uncertainty; anchor design), plus the two in Decision 4 if adopted.
- **Open science (JCB, required since 2026):** deposit of the data (pseudonymised) and the R pipeline with licence and codebook, with the links in the manuscript.
- **Statements:** data availability, funding, ethics approval and consent, conflict of interest, and a detailed AI-use disclosure (tool, version, dates, purpose, sections, how outputs were checked). None exists in the file yet.
- **Final word count:** count after rendering with references, and confirm the abstract limit in the current guidelines.

## 9. Verification of the revision (30 Nov)

Basis: `manuscript/_review_work/final_state_v2.qmd` (all changes accepted). In this section, "L<n>" refers to that file. Writer's notes: `_review_work/updates.md`, `@@ NOTES`. The author declined Decision 5, so it is not treated as open here.

### 9.1 Status of §3, §4 and §6

| Item | Status | Line now | Still missing |
|---|---|---|---|
| Major 1: GRM against BIC | Partly | L165, L251, L279, L293 | (a)–(c) done. (d) is open: FI-36 (L169) is unanswered, and L251/L293 need a caveat if sirt and mirt used different n. |
| Major 2: R37/R38 | Fixed | L151, L177, L273, L285, L343 | Which raters caused the 170 rejections (AUTHOR, L177). |
| Major 3: raw mean over-read | Fixed | L257, L297, L299, L311 | — |
| Major 4: untested conditionality | Fixed | L22, L99, L269, L353 | — |
| Major 5: literature, rater count | Fixed | L67, L77, L105, table L376–391 | — |
| Major 6: length | Partly | whole text | Still about 1,400–1,900 words over (§9.4). |
| Major 7: CONFIRM verdicts | Fixed | all 13 resolved | The new CONFIRMs (L273, L285, L341 ×2, L343) await the author. |
| Minor 1: spacing | Fixed | L59, L67, L73 | Deletions left new stray spaces (§9.2, item 6). |
| Minor 2: "90%" | Fixed | L173 | — |
| Minor 3: FI-4 | Fixed | L145 only | — |
| Minor 4: duplicates in Limitation 4 | Fixed | L341 | — |
| Minor 5: unordered steps | Fixed | L341 | CONFIRM. |
| Minor 6: callout | Fixed | L305–311 | — |
| Minor 7: planned analyses | Fixed | L347 | "Among" covers the two new pending analyses. |
| Minor 8: Discussion opening | Fixed | L269 | — |
| Minor 9: Hickey/Clements | Fixed | L287 | VERIFY kept. |
| Minor 10: expertise ×3 | Fixed | L113, L337 | — |
| Minor 11: Primi | Fixed | L285 | — |
| Minor 12: R26 | Fixed | L341 | CONFIRM (optional). |
| §4: abstract | Fixed | L22 (219 words) | Optional: after a two-part subject, "has not been calibrated" reads better as "have"; "graded-response judge response theory (JRT) scores" is heavy (use "JRT scores from a graded response model"). |
| §6: judgement | Fixed | L73, L77, L303, L337 | — |
| §6: per cent | Fixed | L177, L181 ("95%") | — |
| §6: generalized/generalizability | Kept as agreed | — | — |
| §6: "soccer" | Kept (quotation) | L370 | — |

Counts: 22 fixed or kept as agreed, 2 partly (Major 1d, Major 6), 0 not fixed.

### 9.2 Newly broken or newly inconsistent

1. **L269, last sentence.** "More qualified than the fit tests alone suggest" assumes that the fit tests favour flexibility. L251 and L293 now say that the criteria disagree and that BIC favours the constrained models. Write "than the LR tests and AIC alone suggest", or delete the clause.
2. **L279 against L297.** L279 argues that "four" is GRM-specific because reliability was "lower under M1 (.672)". L297 calls the same values "similar across them (.672 to .706)". Use one neutral wording in both places, for example "ranged from .672 (M1) to .706 (GRM); the differences were not tested".
3. **L93.** The merge produced "Resampling and generalizability approaches (see How many raters are enough is conditional) …". That section never describes resampling. The merge also lost the resampling citations (kaufman2013, barth2021, terai2026) and the information about which approach is pool-specific and which treats raters as interchangeable. Restore that attribution in one sentence, or drop the cross-reference.
4. **L353, Conclusion.** "A gap that we attribute mainly to the sparse design" lacks the R37 qualification that L273 now carries (under a CONFIRM). Add "and in part to the estimated parameters of a few imprecisely estimated raters", or follow whatever the author decides at L273.
5. **L67 against table row L381 (hass2018).** The text puts Hass et al. under "where the person-by-task variance is large … more tasks are needed". The row reports large rater main effects (severity). That is a different variance component, and it does not show that more tasks were needed. The mismatch was already latent in the old L67, but text and table now sit side by side. Neither was checked against the PDF, so the author should check both and align them.
6. **Stray multiple spaces left by deletions.** They collapse in rendering, so this is cosmetic only: L65, L141, L151, L207, L219, L273 (three), L285 (two), L287 (two).
7. **Supplement numbering.** The first table cited in the text (L67) is now a supplementary one. Quarto numbers tables in the order they are defined, so the numbering does not break, but JCB will expect supplementary objects to be labelled separately (Table S1 …). This was already true of all supplement objects and should be fixed before submission.

**Checked and clean:**
- Every main-text embed (7 tables, 6 figures) and every supplementary embed is cited in the text.
- Nothing refers to the old callout or to removed passages: "recommendation 3" at L321 matches the new list.
- No CONFIRM, AUTHOR or FILL IN marker is obsolete. FI-21 now appears three times (L129, L303, L337), which is redundant but not wrong.
- No citation-syntax errors, and no American spellings apart from the agreed "generalized/generalizability".
- The numbers newly added in L251, L255, L341 and L343 match `03_findings.md`: BIC differences 161.3 and 149.4; threshold SEs of R18 and R38, 2.88 and 1.63; 181 ratings in category 7. "Twelve raters never used category 7" (L287) and "thirteen left at least one category unused" (L153) are consistent with each other.

### 9.3 Supplement

The moved material reads properly. L415 (estimation and fit) and L471 (degrees of freedom in the ladder; 33 × 5 = 165 checks out) stand on their own and match the Method pointers at L169 and L173. One small duplication: the reason "each product's score is estimated from the very ratings being checked" appears at both L173 and L415, so keep it in one place. The supplement introduction (L364) lists the new content correctly.

The literature table (L376–391) matches L67 and the old text word for word. Checked against the sources I read:
- long2022: median 11, mean 47, range 2–850 (p. 1414). Correct.
- kaufman2008a: .83 for 10 expert poets (p. 174). The .58 is their Spearman–Brown projection for novices and is labelled correctly.
- long2015: about five raters on the earth task, about 10 on the water task (Table 3). Correct.

Not re-checked this round: silvia2008, kaufman2007, hass2018, vanhooijdonk2022, kaufman2013, barth2021 and kaufman2008 rest on the old text. The writer confirmed terai2026 from the abstract only.

Two optional points:
- The Criterion column for hass2018 does not say whether the coefficient is relative or absolute. That matters, because the same row reports rater main effects.
- forthmann2025, the closest precedent, could get its own row (response level, GPCM simulation, r = .80 ≈ reliability .64, four ratings). Then the table would cover every benchmark the Discussion compares with.

### 9.4 Length

The main text is about 10,400 words and the references about 3,000–3,500, so the total is about 13,400–13,900 (more if JCB counts the abstract). That leaves 1,400–1,900 words to cut. The eight entries that are no longer cited (NOTES d) drop out of the rendered reference list automatically, so take the reference count from the rendered PDF.

The most effective further cuts:

| # | Lines | Cut | ~Words |
|---|---|---|---|
| C1 | L341 | Shorten Limitation 4 to about 180 words. Delete "Of the reliability and agreement figures …", the M1–M2 sentence (already in the Method) and the last two sentences, including the duplicate predictive ANALYSIS PENDING (already at L299). | 170 |
| C2 | L273, L279 | In L273, delete "With the same raters … (projection)" and "These values are implied … evidence for it". The .703/.833 values already appear at L223 and L279. Compress "not an absolute requirement … another target" (L279) to one clause. | 150 |
| C3 | L297, L321 | In L297, delete the third statement that severity confounds raw means ("Unweighted means … @myszkowski2019"). Delete L321, which repeats recommendation 3, and move its ANALYSIS PENDING marker to L309. | 150 |
| C4 | L79, L81 | In L79, merge the three motor-action citations into one clause and drop the choreography sentence. In L81, delete "The football studies named above already rate football behaviour" and the last sentence, which restates L107. | 150 |
| C5 | L159–161, L229–237, L255 | Move the IRT background (L159) and the definition of step parameters to the supplement. In the Results, reduce the enumerations of response styles, thresholds and M1 fit to ranges plus a pointer to the tables. | 250 |
| C6 | References | Remove citations used only for framing: wef2025, oecd2024, santos2016, batey2012, paca2019, acar2023, acar2024, preston2000, lozano2008, leckie2011, myford2009, patz2002, uto2020, and two of orth2017/vaughan2019/rasmussen2019 (about 30 words per entry). | 450 |

C1–C6 together save about 1,300 words. To be safe at the upper estimate, also delete the last three sentences of Limitation 5 (L343; they repeat L181, L191 and L153; about 90 words) and merge L113 into L107 (about 70 words).
