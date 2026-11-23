# Review of the revised manuscript (2026-11-23, JCB Route-B writing pass)

Reviewed as a skeptical referee for *The Journal of Creative Behavior*. Basis: `manuscript.qmd` as revised (line numbers refer to this file), the editorial brief `01_manuscript_revision_instructions_JCB.md` (§6 is the acceptance test), `revision_brief_2026-11-23.md`, `change_log_2026-11-23.md`, and the baseline `b1ace6c`. Render facts were taken from the coordinator and not re-checked: PDF builds without citeproc or cross-reference warnings; Method, Results and Supplement are byte-identical to the baseline.

What I checked myself: every number in the abstract, Introduction, Discussion and Conclusion against the manuscript's own Method and Results text; Forthmann et al. (2025) against `pdfs_to_import/forthmann2025.pdf` (pp. 1–12). What I did not check: `03_findings.md` and `02_artifacts.md` (Results are unchanged from a baseline that was reviewed before), the other local PDFs, the supplement, and JCB's current author guidelines (word and abstract limits are stated below as things to confirm, not as known limits).

The ANALYSIS PENDING markers and the open FILL IN markers are treated as intentional and are not counted as defects of this pass.

## Summary assessment

**As a writing pass: passes the §6 checklist on 9 of 11 items, with two partial passes (items 3 and 7). As a submission: major revision.**

The Route-B reframing works. The Introduction now leads with consensus versus precision, acknowledges the nonverbal and football precedents before stating the gap, and carries no priority claims. The numbers in the rewritten sections match the Results everywhere I checked (see Consistency check). The qualifications on "four" are consistent.

Three things would draw a referee's fire:

1. The paper's organising claim, that dynamic action products need their own calibration, is motivated but never tested, and the abstract's last sentence says the findings "suggest" it. The body is honest about this; the abstract is not.
2. The Forthmann comparison stops one step short. The manuscript says the criteria differ and that "four" is not a replication, but does not say what the present data give under Forthmann's criterion. Any referee can read that off the manuscript's own projection, and the answer changes the story (Major 2).
3. Length. The Discussion and Conclusion are about 5,100 words, nearly twice the Introduction and well above the Results they discuss. About 1,200 words can go without losing a claim (Major 4).

Beyond this pass, the open Method markers (rater backgrounds, action selection, ethics, allocation) remain submission blockers, and two of them bear directly on the Route-B argument (Major 5).

## §6 checklist

| # | Item | Verdict | Evidence and remaining gap |
|---|---|---|---|
| 1 | Intro leads with situated action products and consensus versus precision | Pass | l. 49–51 open on evaluation of outcomes; l. 51 ends on consensus versus single-product precision. JRT first appears at l. 55 as one of four quantities. |
| 2 | Visual, music, dance, football precedents acknowledged; rating-design gap survives | Pass | l. 67 (precedents, ends "thus not new, in sport or elsewhere"); l. 69 and l. 71 (gap). One slip: l. 71 "The football studies named above already rate actions" cites `roca2018`, which l. 67 describes as verbal responses to video scenes (Minor 3). |
| 3 | Forthmann and Pellegrino treated accurately | Partial | Forthmann (l. 61, l. 253): accurate against the PDF, see Major 2 and Decision 1. Pellegrino (l. 79, l. 277): qualitative only, two VERIFY flags open; cannot pass until the full text is checked. |
| 4 | No transfer of verbal ratings-per-response to action scores | Pass | l. 71 last sentence, l. 253 "not a threshold that the two studies jointly establish", l. 297 point 6, l. 326. |
| 5 | "Four" always tied to model, simulation, sample, criterion, scale, pool | Pass | l. 245, 255, 285, 293, 326 are fully qualified. Weakest instances: abstract l. 22 ("In model-based simulations", no rater pool) and l. 249 first sentence ("in the simulations four ratings per action were needed"). Both acceptable in context. |
| 6 | Time pressure describes action production only; no causal claim | Pass | l. 69 ("The time constraint belongs to the production of the action, not to its rating"; "not established causes"), l. 304. |
| 7 | Numbers and uncertainty statements match, including the 18-rater alpha caveat | Partial | All study numbers match (Consistency check). Caveat present at l. 22, 249, 292, 316, 326. Fails on one literature statement that is internally contradictory (l. 59, `long2022`; Major 3) and on one new overstatement (l. 287; Major 6). |
| 8 | Why model complexity may or may not matter, with LR/AIC versus BIC and score stability | Pass | l. 269–277. Clear four-way distinction. Too long (Major 4). |
| 9 | Placeholders remain placeholders; no G-study | Pass | Five markers at l. 255, 277, 287, 300, 314. No values invented. |
| 10 | References and cross-references compile | Pass | Per coordinator render. Two citation-form defects that render without warning (Minor 1). |
| 11 | Discussion and Conclusion address a creativity-measurement audience | Pass, with reservation | The opening (l. 245) and Implications (l. 279–289) do. The Conclusion (l. 326) is a numeric recap, not a statement for that audience (Major 4, cut 9). |

## Major issues

### 1. The abstract claims what the Discussion disclaims

**Problem.** Abstract, last sentence (l. 22): the findings "suggest that creativity ratings of dynamic, embodied actions require design-specific calibration rather than uncritical transfer of benchmarks from other product domains." The Discussion says the opposite about what the data can show: l. 245 "they do not show that the dynamic nature of the actions produced these figures", l. 285 the figure "cannot be attributed to any one of domain, rater pool, scale, target or object", l. 304 first limitation. There is no comparative arm, and the one external number available (Forthmann's four) happens to coincide.

**Why it matters.** The abstract is what a JCB editor reads. A referee will set this sentence against Limitation 1 and call it overinterpretation. The first abstract sentence ("How reliably can creativity be judged when the product is a dynamic action rather than a verbal idea or static artifact?") sets up a contrast the study cannot answer either.

**Fix.** Replace the last sentence with a claim the data carry, for example: "The required number of ratings is therefore conditional on the rater pool, scale, model and reliability criterion, and benchmarks from other product domains cannot be assumed to transfer." Recast the first sentence as a question about this product class only, for example "How reliably can the creativity of individual football actions be judged, and how many ratings does each action need?" This departs from the 03 abstract, so it is the author's call (Decision 3).

### 2. The Forthmann comparison is accurate but incomplete, and the missing step is the interesting one

**Problem.** I checked the PDF (p. 7): "reliability refers to the estimated squared correlation between the estimated latent creative quality ... and true latent creative quality. The square-root of this estimate is also known as factor determinacy index (FDI)"; target "FDI of .80". So l. 61 is right: their target corresponds to a reliability of .64, and the manuscript's criterion is the stricter one. But the manuscript then stops at "not a replication under the same estimand" (l. 61, l. 253). It never says how the present data fare under Forthmann's criterion.

The manuscript's own projection (l. 195) gives simulated reliability .526 at one rating and .702 at two. If simulated reliability is read as a squared true-estimated correlation, a reliability of .64 is passed at two ratings here, against four in Forthmann's data. That is my reading of the manuscript's figures, not a computed result: the simulated reliability is an empirical-reliability estimate, and its equality with the squared correlation of true and estimated scores should be confirmed in the simulation, where the true values are known.

**Why it matters.** As written, the reader is told twice that "four equals four" is a coincidence and is left to wonder what the like-for-like comparison is. A referee who knows Forthmann's paper will do the arithmetic. The result is also the closest thing the paper has to cross-domain evidence, so it serves Route B, provided it is hedged (different raters, scale, model, product).

**Fix.** Two steps. (a) In this pass: add one sentence at l. 253 stating that the like-for-like comparison has not been made, so the reader sees the gap is known. (b) In the analysis pass: add to `02_additional_analyses_plan.md` a one-line computation, the correlation of true and estimated scores per k in the existing projection, and report the smallest k at which it exceeds .80. Add a sixth marker, for example `**[ANALYSIS PENDING: projection under Forthmann's FDI criterion]**`. Do not insert the two-ratings figure by hand.

### 3. One literature sentence contradicts itself (l. 59, `long2022`)

**Problem.** "half of the studies used fewer than 10 raters, although the median across all studies was 11". If half used fewer than 10, the median cannot be 11. The project's own evidence file (`07_rater_number_evidence.md`, row `long2022`) says "Most reviewed studies had fewer than 10 raters; mean and median about 5", which disagrees with both halves. The "fewer than 10" wording was already in the baseline; the change log says "about five on average" was dropped in this pass and that `long2022` was not checked against the local PDF.

**Why it matters.** It is the umbrella review that the estimand argument leans on, and the error is visible without consulting the source.

**Fix.** Check `found_pdfs/long2022` and restate. Until then, cut to the qualitative half ("domains, raters and reliability conventions varied widely") and add a VERIFY flag.

### 4. Length: about 1,200 words of the Discussion duplicate the Results or each other

**Problem.** Discussion plus Conclusion is 5,141 words against an Introduction of 2,766 and a Results section that is shorter than its own discussion. Much of the growth is restatement. Confirm JCB's word limit before deciding how far to cut; the cuts below are worth making regardless.

**Fix.** Concrete cuts, with rough savings:

| # | Where | Cut | Words |
|---|---|---|---|
| 1 | l. 245 opening | Delete the last sentence ("Because no other product class was rated ..."); it is Limitation 1 verbatim in substance. Brings the opening to about 152. | 20 |
| 2 | l. 249 RQ1 ¶1 | Remove the subset and bootstrap detail for the conventional indices (25 raters, 2,984 products; 18 of 25 raters, 1,948 products; 513 of 1,000). It is in Results l. 187, Method l. 157, callout point 1, Limitation 7 and the Conclusion. Keep ".402 against .959, which rests on 18 raters". | 70 |
| 3 | l. 253 RQ1 ¶3 | Replace the Silvia / Kaufman / Barth / Terai catalogue with one back-reference to the Introduction (l. 59), which gives the same figures. Keep Forthmann and the football-panel sentence. | 90 |
| 4 | l. 255 RQ1 ¶4 | Drop the second recital of .526 → .702, .785 → .832 and .928 (already at l. 249 and l. 195). Keep the cost figures, which are the new content. | 50 |
| 5 | l. 259 RQ2 ¶1 | Remove the rater-by-rater detail (R09, R06, R25, R12, R26, R27, R30 with counts and standard errors); it repeats l. 217 and l. 221. Keep the two inferences: the spread in discrimination is not mainly noise, and rating count did not guarantee precision. | 110 |
| 6 | l. 253, 263, 265, 287, 306, 322 | "Expertise was not analysed / raters cannot be selected from these data" is said six times. Keep l. 265 and l. 306; delete the clause at l. 253 (end), l. 263 (last sentence, shorten), l. 287 (last sentence). | 80 |
| 7 | l. 271 RQ3 fit ¶ | Compress to three sentences: LR and AIC reject both constraints, BIC does not, GRM and M1 tie on BIC; the answer depends on the criterion. Parameter counts and the explanation of the BIC penalty are in Method l. 145 and Results l. 227. | 70 |
| 8 | l. 273 RQ3 misfit ¶ | The R30 / R11 exceptions and the unordered-steps sentence are supplement-level detail. Keep the first two sentences and "the account is illustrative". | 80 |
| 9 | l. 275 RQ3 ordering ¶ | τ_b = .773 and .076 appear twice in the same paragraph; delete the second occurrence. Merge the two caveat sentences on quintile changes and on τ_b versus ρ. | 60 |
| 10 | l. 281–300 Implications | The ladder and the callout say the same things: "For measurement" = point 1; "For design" = points 2 and 3; "For modelling" = point 5; l. 285 first half = point 6. Keep one. Recommended: keep the callout (it is what readers will cite), reduce the ladder to one paragraph that holds only what the callout lacks (the theory point at l. 283 and the sentence that the decision is ratings per action and linking, not panel size). | 280 |
| 11 | l. 304–322 Limitations | Nine numbered limitations plus a future-work list. Merge Fourth into a clause of l. 255, which already lists the simulation assumptions; merge Sixth into Fifth; fold Eighth into Seventh. The future-work paragraph (l. 322) repeats each limitation as a wish; cut to the three analyses that are planned. | 200 |
| 12 | l. 326 Conclusion | About 290 words and twelve numbers, all stated before. Cut to about 130: contribution, the conditional four, the design lesson. At most .695, .970 and four. | 150 |

Total about 1,250 words, leaving the Discussion and Conclusion near 3,900.

Introduction, smaller savings (about 300 words): l. 51, the last two sentences make the same point twice, keep one; l. 59, the brief asked for "a compact comparative paragraph or small table", and a five-row table (study, object, criterion, figure) would replace about 230 words and make the non-comparability visible; l. 91 and l. 93 restate the RQs twice more (mapping paragraph, then four contributions), so cut l. 91 to its last sentence and state the contributions in two sentences.

### 5. Two open Method markers undermine the Route-B argument, not just the Method

**Problem.** Route B presents football actions as a substantive product class judged by raters who know the domain. Two things the argument needs are still FILL IN: how the actions were selected (FI-2, l. 109) and who the raters were (FI-21, FI-31, l. 105). The Introduction itself cites the evidence that makes this bite: l. 57, novices reached an alpha of .94 while correlating .22 with experts. A referee will turn that sentence on the present study: a pairwise alpha of .959 from student raters says nothing about convergence with football experts. Limitation 2 (l. 306) says expertise was not assessed but does not draw this consequence. Technical correctness and aesthetic appeal were collected and not analysed (l. 117, l. 304), so discriminant validity, the first thing a JCB referee asks of a new rating domain, is also absent.

**Why it matters.** For a creativity journal the question "is what these raters agree on creativity?" precedes "how many ratings". The paper answers only the second. That is a defensible scope, but it has to be stated as a scope.

**Fix.** (a) Resolve FI-2 and FI-21 before submission; they are not cosmetic. (b) In Limitation 2, add one sentence applying the Kaufman et al. result to this study: reliability here is consistency within this rater pool, and convergence with expert judgment is unknown. (c) Add a sentence to the Introduction's scope statement (l. 91) that the study concerns precision, not validity. (d) Consider whether the creativity–technical–aesthetic correlations, which exist in the data, belong in this paper; that is an analysis decision for the author.

### 6. One new sentence overreaches against the football literature (l. 287)

**Problem.** "in such a pool, panels of three or four raters without a rater model would carry unquantified rater effects." Two defects. First, the Introduction now says "three to five" (l. 71) and the Discussion "three to five" (l. 253); "three or four" is a leftover from the baseline. Second, the football studies it alludes to used fully crossed panels (l. 71: "five experts each rated every action"). In a crossed design every action is rated by the same raters, so severity differences do not confound the ordering of actions; they matter when different raters rate different actions, as the manuscript itself says at l. 75 and l. 259.

**Why it matters.** It reads as a criticism of Kempe, Memmert, Zahno and others that does not hold for their designs, and those authors are likely referees.

**Fix.** Restrict the sentence to sparse designs: "where different actions are rated by different small subsets of such a pool, raw means would carry unquantified rater effects." Drop the panel-size figure.

### 7. "The gap belongs to the design and not to the raters" is stated more firmly in the Conclusion than the evidence allows

**Problem.** l. 249 says "We read this gap as a property of the design, not of the raters", then correctly adds that the simulation values "are implied by the fitted model ... and are not independent evidence for it". The Conclusion (l. 326) drops both hedges: "the gap between them belongs to the design and not to the raters". The sentence also covers Krippendorff's alpha (.402), whose distance from the other indices is a matter of estimand and of the raters, not of sparsity.

**Fix.** In the Conclusion, limit the statement to the .695 versus .970 contrast and keep "under the fitted model". At l. 249, the paragraph argues the point three times (Spearman–Brown, full-panel definition, simulation); once is enough.

### 8. Two taxonomies of "four quantities" that do not map onto each other

**Problem.** The Introduction (l. 55) defines four quantities: single-rating agreement, aggregate consistency, person-level reliability, latent product-score precision. The second contribution (l. 93) and the Results (l. 187) set four indices side by side: single-rating agreement, aggregate consistency, empirical reliability of the obtained scores, model-based full-panel reliability. Person-level reliability is in the first list and not in the study; the split of the fourth quantity into "obtained" and "full panel", which is the paper's central contrast, is not in the first list. rel_post and simulated reliability add two more.

**Why it matters.** The estimand distinction is the paper's main intellectual contribution for JCB. A reader who learns one four-part scheme and is then given another will lose the thread.

**Fix.** At l. 55, say that the third quantity is included because the literature reports it and is not estimated here, and split the fourth explicitly into precision of the scores obtained under the realised design and precision under a hypothetical complete panel. Then l. 93 follows without a second scheme.

## Minor issues

1. **Narrative citations in the wrong form.** l. 79 and l. 277: "Pellegrino et al. reported ... [@pellegrino2025]" renders as "Pellegrino et al. reported ... (Pellegrino et al., 2025)". Use `@pellegrino2025 reported`. The project rule is that citation formatting is mechanical, so this is a key-syntax fix, not a hand edit.
2. **Zahno ICC (l. 71).** ".63 for creativity" is given without the ICC form. A single-rater and an average-rater ICC are different estimands, which is this paper's own point. State the form from the PDF or drop the figure. Both Zahno figures are new to the manuscript and need author confirmation.
3. **"Already rate actions" (l. 71).** The citation list includes `roca2018` (verbal responses to video scenes, l. 67) and `memmert2010` (game-test situations). Either narrow the list to the studies that rate performed actions or write "rate football behaviour".
4. **Trailing clause (l. 67).** "further ratings of actions observed in competition exist [@zahno2024]" is vague and unverified per the change log. Integrate it into the list or cut it.
5. **Forward reference (l. 61).** "That criterion is not the one used in the present study, a reliability of .80" introduces the study's criterion before the study. Move the comparison of criteria to the Discussion (l. 253), where it is repeated anyway, and leave in the Introduction only what Forthmann et al. did and how they define their target.
6. **Primi severity ranges (l. 259).** "−1.18 to .64 logits in their first study and 0.90 in their second" mixes a pair of endpoints with a span and mixes ".64" with "0.90". Give both as spans or both as endpoints, with one leading-zero convention. Baseline content, but it sits next to the manuscript's own span of 2.388 and invites comparison.
7. **Citation stacks (l. 69, l. 71).** Five keys for "performer and environment" and eight for divergent thinking in sport. Trim to two or three each; a creativity journal referee will not check ecological-dynamics sources, and the stack slows the paragraph Route B depends on.
8. **JRT paragraph (l. 77).** One paragraph of about 330 words that runs from MFRM through JRT, four applications, PISA tree models and a questionnaire study. The JRT section's share of the Introduction (about 22%) is within the brief's 20–25%, but split the paragraph after the definition of JRT. The `shin2025` clause can go.
9. **Callout (l. 291).** A Quarto callout may not survive journal typesetting. Plan to submit it as a numbered list or a table.
10. **Numerals.** "7 to 15 non-experts" (l. 253) against "seven or more" (l. 59); "7-point" and "seven-point" both occur (l. 113, 117, 253, 255). Pick one per APA.
11. **"Large panel" (l. 245).** "a consistency coefficient for a large panel was high": no action was rated by the 18 raters. "for a notional panel of 18 raters" is more exact and costs nothing.
12. **Change log versus coordinator counts.** The log estimates 2,650 and 5,000 words; the counted values are 2,766 and 5,141. Correct the log so the record is right.

## Consistency check

Checked against the manuscript's own Method and Results text. No mismatch found in any study number.

- Abstract (l. 22): 9,831; 3,841; 25; .402; .959 (18 raters); .695; .970; .526 → .832; four. All match l. 129, 187, 195.
- Discussion opening (l. 245): 3,841; four; matches.
- RQ1 (l. 249–255): .695, .970, .691, .837, .928, .402 (25 raters, 2,984 products), .959 (18 raters, 1,948 products, 513 of 1,000), .526, .703, .815 (93 products), 7,098, 3,157, 16,929, .526 → .702, .785 → .832. All match l. 187–199. Arithmetic holds: 3,841 − 857 = 2,984; 857 + 2,227 + 73 = 3,157; 857 × 3 + 2,227 × 2 + 73 = 7,098; 9,831 + 7,098 = 16,929. The statement that observed means lay at or below the simulated range from three ratings on, except at nine, matches l. 195.
- RQ2 (l. 259–265): 2.388 (= 1.383 + 1.005); R09 0.95 (SE 0.15); R06 3.15 (SE 0.45); rating counts 520, 138, 264, 136, 47; 3.96 [0.66, 8.40]; 0.13; eight raters without the top category (l. 129: six plus R17 and R27). All match.
- RQ3 (l. 271–277): 0.416; 165, 141, 31; 0.298 to 3.056; 10.254; .980 to .997; .663 to .695; .978; .188 and .040; .073 and .016; .773 to .861; .065 to .076; 2.129. All match l. 227–239.
- Callout and Limitations: .695, .959, .970, .402, .526, .703; 36 pairs, R02 in five of 10; 487 = 1,000 − 513; R26 136 ratings. All match.
- Conclusion (l. 326): all match.

Not verifiable from the text alone (table-level; baseline content, unchanged): l. 273, that R18, R09 and R17 have the three lowest M3 discriminations and that R26 and R12 have the two lowest M1 infit values.

Literature statements:
- Forthmann et al. (2025): 3,236 responses, 209 participants, three raters, five-point scale, GPCM, FDI target of .80, reliability defined as the squared correlation. Confirmed against the PDF, pp. 7 and 10–11. The "four exceeded, three did not" result is on later pages that I did not read; the change log reports it as checked.
- `long2022` (l. 59): internally contradictory and inconsistent with `07_rater_number_evidence.md` (Major 3).
- Five VERIFY flags open (l. 67, 77, 79, 263, 277); none carries a number.
- New and unconfirmed: Zahno and Hossner's five experts and ICC of .63 (l. 71).

Estimands kept apart: yes throughout. The one place where two are run together is the Conclusion sentence on "the gap" (Major 7).

## Decisions for the author

1. **The ".64" clause (l. 61): keep, in a form that shows the derivation.** The arithmetic is right and the source supports it: Forthmann et al. define reliability as the squared correlation and name its square root the FDI (PDF p. 7). Without the figure, "the less strict of the two" is an unsupported assertion. Against keeping it: the project rule that no number is reconstructed outside the interpreter. Recommended wording: "their target of FDI = .80 corresponds, by their own definition, to a reliability of .80² = .64", with the page reference. The alternative is to cut the number and keep only "less strict, because they define reliability as the square of this correlation". Either is defensible; the current wording, which presents .64 without showing where it comes from, is the weakest of the three. Whatever is chosen, see Major 2: the clause invites the like-for-like question.

2. **Discussion opening, 173 words against a target of 100–160.** Cut the last sentence (the writer's own suggestion). It lands at about 152, and the caveat is the first limitation. If Major 1 is not adopted and the abstract keeps its last sentence, keep the caveat here instead and trim "Together, the findings show why ..." to stay in range.

3. **Abstract: verbatim 03 text, or amended.** I recommend amending the first and last sentences (Major 1) and adding "CAT-style" once: "We analyzed 9,831 CAT-style creativity ratings ...". The brief's own §2 asks for the qualification to be prominent in the abstract, and the keyword list carries "consensual assessment technique" without it. Also confirm JCB's abstract word limit; the current abstract is roughly 220 words by my estimate.

4. **American or British spelling.** The body is British throughout (about 13,000 words); the abstract is American (about 220). JCB is a US-edited Wiley journal and publishes in American English as far as I know; confirm in the author guidelines. If American is required, convert the body in one mechanical pass at the end, after the cuts. Until then, make the abstract British so the file is consistent. Do not leave it mixed for submission.

5. **PISA (l. 77).** The clause on item response tree models for the PISA creative-thinking tasks is peripheral to the argument. Cut it (preferred, and it shortens the paragraph in Minor 8), or spell out "Programme for International Student Assessment (PISA)" at this first use.

6. **A sixth ANALYSIS PENDING marker** for the projection under Forthmann's criterion (Major 2). It is a one-line addition to the existing simulation and gives the paper its only like-for-like cross-study comparison.

7. **Ladder or callout in Implications** (Major 4, cut 10). Keeping both is the largest single source of duplication. I recommend the callout.

8. **Literature table in the Introduction** (Major 4, Introduction savings). The brief permits "a compact comparative paragraph or small table". A table would add a display item; the brief also says tables are not changed without approval.

9. **Scope sentence on validity** (Major 5c) and whether the creativity–technical–aesthetic overlap belongs in this paper (Major 5d).
