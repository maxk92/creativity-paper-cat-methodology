# Change log (2026-11-23): JCB retargeting, Route B, writing-only pass

Baseline: commit `b1ace6c`. Sources: `revision_brief_2026-11-23.md`, `../01_manuscript_revision_instructions_JCB.md`, `../03_proposed_abstract.md`. No analyses were run and no table or figure was changed.

This log has two parts. Round 1 records the first writing pass. Round 2 records the changes made after the review (`05_review.md`) and the author's decisions; where the two differ, Round 2 describes the current file.

# Round 1 (writing pass)

## (a) Changes by original heading

### YAML
- `abstract:` replaced with the copy-ready abstract from 03, verbatim (amended in Round 2).
- `keywords:` replaced with the 03 list (written as a YAML list, commas instead of semicolons).
- Title, shorttitle, author block and the `AUTHOR TO CONFIRM` ORCID comment are unchanged.

### Introduction, opening two paragraphs
- Now opens with the recognition of creative behaviour through evaluations of its outcomes and the definition. WEF, PISA and sport motivation condensed to one sentence (keys kept).
- The 446-study percentages from `paca2019` were dropped; the citation remains with a qualitative statement.
- New closing sentences separate panel consensus from the precision of a single product's score.

### `## How many raters are enough is conditional` (heading kept)
- Starts with the four estimands (single-rating agreement, aggregate consistency, person-level reliability across tasks, latent product-score precision).
- The catalogue of rater-number studies is compressed into one comparative paragraph, organised by person level and product level. Dropped figures: the 26.6% and 56.9% rater variance of `hass2018`, the task numbers of `vanhooijdonk2022`, the .58, .53, .66, .93, .86 and .56 values of `kaufman2008a` and `kaufman2013`, the composite figures of `terai2026`, and "about five on average" from `long2022`.
- New paragraph on Forthmann et al. (2025) as the closest precedent.
- The sentence "We located no study ... sport, music, mathematics, advertising or programming" was removed and replaced with the softened wording from 01 §3.2, after a mention of nonverbal precedents.

### `## The verbal bias and the sport case` → `## From static creative products to situated creative actions`
- Rebuilt as three steps: nonverbal precedents first (music, drawings, choreography, football); then the less calibrated product class (individual dynamic, embodied, situated actions, produced under time constraints and evaluated afterwards from video); then performed action versus verbal idea generation (`zahno2023`).
- States that the time constraint belongs to the production of the action, not to its rating, and that these features are not established causes of lower or higher agreement.
- "None examined how many raters are needed ..." replaced with the measurement-design calibration gap. "three or four coaches" became "three to five", because `zahno2023` (five experts) is now included.

### `## From averages to judge response theory`
- Shortened from three paragraphs of method critique to one, plus material on what rater models have already done (Primi; Myszkowski and Storme; Barbot; Pellegrino; Forthmann; Goecke) and a paragraph on the narrow Route-A question.
- "We located no application to ratings of sport actions" softened to "appear to be scarce".
- Pellegrino et al. (2025) added as evidence that adjustment need not change scores.

### `## The present study`
- One sentence added on why the ratings are called CAT-style.
- The two-sentence gap and aim from 01 §3.5 inserted before the RQs. RQ1 to RQ3 are word for word unchanged.
- Contributions reordered; the "first study to adapt judge response theory to single actions in sport" claim was removed, and no priority language remains.

### Method, Results, Supplementary Material
- Unchanged. Exception A(a) was not used: the Method Overview already opens with "This was a CAT-style rating study" and lists the three departures, so the qualification was added in the Introduction, Discussion and Conclusion instead.
- Exception A(b): no factual inconsistency was found in Method or Results.
- These sections were retyped, because only whole-file writes were available. The coordinator's diff after Round 1 found them byte-identical; the same check is needed after Round 2.

### `# Discussion`
- New integrative opening before RQ1.
- RQ1: Forthmann et al. (2025) first in the comparison; new paragraph on the design implication, the pragmatic status of .80 and the cost.
- RQ2: new paragraph linking to Hickey (2001), Clements et al. (2018) and Primi et al. (2019).
- RQ3: reorganised around fit, rater-effect characterisation, observed ordering and predictive accuracy; new paragraph citing Pellegrino et al. (2025).
- `## Designing creativity-rating studies for nonverbal, time-pressured products` → `## Implications for assessing creative actions`. Callout structure, title, six points, cross-references and the FI-4 marker kept; points 2, 3 and 6 reworded.
- Limitations reordered, with the missing cross-domain design first and the missing expertise assessment second. "No confidence intervals exist for the agreement statistics" replaced as 01 §2 instructs, using the 487 of 1,000 figure from the Method.

### `# Conclusion`
- Rewritten per 01 §4.7, ending on the suggested sentence.

## (b) Bibliography and citekeys (Round 1)
- New in the bib (added by the coordinator): `clements2018`. Citekey new to the text: `clements2018`.
- No citekey was removed in Round 1. No bib entry was edited.

## (c) Mismatches between 01 or 03 and the manuscript
- Numbers: none. Every figure in the 03 abstract and in the 01 §2 table matches the manuscript.
- 01 and the baseline treat Zahno and Hossner (2023) as ratings of actions in competition; the paper describes a semi-structured 2-vs-1 game situation in a field experiment. The Introduction says "on-field game situation".
- 01 §2 gives the reversed pairs as percentages; the manuscript reports proportions (.076, .066, .065), which are kept.
- The 03 abstract was American English and did not say "CAT-style" (both resolved in Round 2).

# Round 2 (review)

Source: `05_review.md` and the author's decisions as passed on by the coordinator. All major and minor points were applied, with the exceptions and conflicts listed under "Open points" below.

## Abstract
- First sentence now asks about football actions only; last sentence replaced with the conditional statement proposed by the reviewer. The claim that dynamic actions require their own calibration is gone.
- "CAT-style" added once. Spelling changed to British ("analysed", "favoured").
- "seven-point" changed to "7-point" to match the Method (Minor 10). No number was added or changed.

## Introduction
- Second paragraph: one closing sentence instead of two.
- Estimand paragraph (Major 8): person-level reliability is marked as reported in the literature and not estimated here; latent product-score precision is split into the scores actually obtained and a hypothetical complete panel, so that the list maps onto the indices in the Results.
- `long2022` (Major 3): checked against `../found_pdfs/long2022.pdf`, p. 1414. The review reports a median of 11 and a mean of 47 raters, and separately that half of the studies had fewer than 10 raters with a mean and median of 5 in that half. The baseline sentence was therefore faithful to the source, which is itself loosely worded. The text now gives the median and the mean only; no VERIFY flag was needed. "Reliability conventions" became "scales", which is what the checked pages support.
- Forthmann paragraph (decision 3, Minor 5): the derivation is shown ("by their own definition, their target corresponds to a reliability of .80² = .64") with a page reference. The comparison with the present study's criterion moved to the Discussion. The CLAIM comment was removed.
- Comparative paragraph tightened. No literature table (decision 5).
- Route-B section: the intraclass correlation of .63 from Zahno and Hossner was dropped, because the page read does not state the ICC form (Minor 2); "already rate actions" became "already rate football behaviour" (Minor 3); `zahno2024` was moved into the list of competition and match-play studies (Minor 4); two citation stacks were trimmed (Minor 7).
- JRT section: paragraph split after the definition of JRT (Minor 8); the PISA tree-model clause and the questionnaire clause were cut (decision 5, Minor 8); the Pellegrino citation is now narrative (Minor 1).
- The present study: the paragraph mapping the RQs was cut to its last sentence; the four contributions are stated in two sentences; a scope sentence says that the study concerns precision, not validity (Major 5c).

## Discussion
- Opening: last sentence deleted (about 152 words); "large panel" became "a notional panel of 18 raters" (Minor 11).
- RQ1, first paragraph: subset and bootstrap detail removed; the design argument is made once (Major 7).
- RQ1, third paragraph: the comparison of criteria is stated here with the .64; a sentence says that the like-for-like comparison has not been made, followed by the sixth marker. The catalogue of other studies is replaced with a back-reference to the Introduction. The expertise clause at the end was deleted.
- RQ1, fourth paragraph: the simulation assumptions (former fourth limitation) are merged in as a clause; the second recital of the projection values was dropped; the cost figures are kept.
- RQ2, first paragraph: rater-by-rater detail removed; the two inferences are kept. The Primi severity ranges ("−1.18 to .64" and "0.90") were removed instead of harmonised, because I could not check them and converting endpoints to a span would create a derived number (Minor 6).
- RQ2, third paragraph: last sentence shortened.
- RQ3: fit paragraph cut to three sentences; misfit paragraph cut to the pattern and "illustrative"; ordering paragraph deduplicated, with the caveats merged. The Pellegrino citation is narrative.
- Implications: the ladder is one paragraph that holds what the callout lacks (the theory point; ratings per action and linking, not panel size). The sentence on "panels of three or four raters" is restricted to sparse designs and carries no panel size (Major 6). The callout is unchanged from Round 1.
- Limitations: six instead of nine. The simulation assumptions moved to RQ1 with a pointer in the third limitation; model comparison merged into model fit; the exclusion rule folded into rater-parameter precision. The second limitation applies the Kaufman et al. (2008) result to this study (Major 5b). The overlap limitation is unchanged (decision 5). Future work is cut to the three planned analyses.
- Conclusion: about 140 words; the only figures are .695, .970 and four. The gap statement is limited to .695 against .970 and carries "under the fitted model" (Major 7). The final sentence from 01 §4.7 is kept.

## ANALYSIS PENDING markers (six)

| Marker | Location |
|---|---|
| `**[ANALYSIS PENDING: correlation of estimated with true latent scores by k (Forthmann criterion)]**` | RQ1, third paragraph (Forthmann comparison) |
| `**[ANALYSIS PENDING: matched classical/JRT reliability-by-k comparison]**` | RQ1, end of the fourth paragraph |
| `**[ANALYSIS PENDING: predictive raw-mean vs JRT comparisons]**` | RQ3, final paragraph |
| `**[ANALYSIS PENDING: predictive raw-mean vs JRT comparisons]**` | Limitations, fourth paragraph (model fit and comparison) |
| `**[ANALYSIS PENDING: k sensitivity to model constraints and parameter uncertainty]**` | Implications, first paragraph, before the callout |
| `**[ANALYSIS PENDING: network/anchor design sensitivity]**` | Implications, comment paragraph after the callout |

The manuscript does not state how the present data fare against a reliability of .64.

## Citekeys removed from the text in Round 2

Applying the review removed nine keys that are cited nowhere else. This conflicts with the standing rule that every citekey stays; the review points were followed, and each removal is listed so that it can be reversed.

- Minor 7 (citation stacks): `hristovski2011`, `hristovski2012`, `memmert2007`, `furley2015`, `fink2018`.
- Decision 5 (PISA clause): `myszkowski2025`.
- Minor 8 (questionnaire clause): `shin2025`.
- Cut 8 (unordered-steps sentence in RQ3): `linacre1999`, `adams2012`.

All other keys remain. No key was added in Round 2.

## Open points

1. **Citation form.** In the Forthmann paragraph of the Introduction, `[@forthmann2025, p. 7]` follows "Forthmann et al. define" and will render the authors twice. Changing it to `[-@forthmann2025, p. 7]` fixes this.
2. **Page reference.** "p. 7" is the page of the author manuscript in `../pdfs_to_import/forthmann2025.pdf`, not a page of the journal article (pp. 167–178). Replace it with the journal page before submission.
3. **Length.** The Discussion and Conclusion are above the 3,900 target (see word counts). The remaining excess is mostly in RQ1, which gained the Forthmann sentences and the simulation assumptions, and in RQ3.
4. **Callout (Minor 9).** Kept as a Quarto callout. It will need to be submitted as a numbered list or table; nothing was changed for this.
5. **Spelling.** The whole file is now British. Whether JCB requires American English is unconfirmed.
6. **Not done, by the reviewer's own scope:** FI-2, FI-21 and FI-31 (Major 5a) are author inputs; the creativity, technical and aesthetic correlations (Major 5d) are an analysis decision.

## Unresolved verification issues (current file)

`[VERIFY]` flags, five, all highlighted, none carrying a number:
1. Introduction, Route-B section: product types and procedures of Hickey (2001), Dollinger and Shafran (2005) and Clements et al. (2018).
2. Introduction, JRT section: how Goecke et al. (2024) used JRT for their human ratings.
3. Introduction, JRT section: size and conditions of the similarity between adjusted and conventional scores in Pellegrino et al. (2025).
4. RQ2: judge-group differences in Hickey (2001) and experience effects in Clements et al. (2018).
5. RQ3: data conditions in Pellegrino et al. (2025).

`<!-- CLAIM: needs author confirmation -->` comments, two: the conditional reading of the model-versus-raw-mean result (RQ3) and the statement that observed actions are a product class distinct from verbal ideas (Implications).

Literature figures checked against local PDFs:
- Forthmann et al. (2025): 3,236 responses, 209 participants, three raters, 5-point scale, generalized partial credit model, target correlation of .80, reliability defined as the squared correlation (manuscript p. 7), four ratings exceeded the target and three did not (manuscript p. 15). The .64 is derived from their definition and is not a figure they print.
- Zahno and Hossner (2023): five experts each rated every action; divergent-thinking training did not lead to more creative on-field actions, motor-skill training did.
- Long and Wang (2022): 84 studies; median 11 and mean 47 raters (p. 1414).
- Not checked: `zahno2024`, which keeps its baseline role.

Retained open markers (none resolved, none removed):
- YAML: `AUTHOR TO CONFIRM` (ORCID of the second author).
- Method and Results (unchanged): FI-35, FI-1 (three), FI-15 (two), FI-31, FI-21, FI-2, FI-32, FI-34, FI-4 (two), FI-22, FI-23, FI-36, FI-9, FI-6.
- Discussion: FI-4 (RQ1, second paragraph), FI-21 (Implications, first paragraph), FI-4 (callout, point 3), FI-1/FI-21/FI-31 and FI-21 (Limitations, second), FI-4/FI-31 and FI-22 (Limitations, third).

## Word counts

| Section | Baseline | After Round 1 (counted by the coordinator) | After Round 2 (hand estimate) |
|---|---|---|---|
| Introduction | about 2,064 | 2,766 | about 2,500 |
| Discussion through Conclusion | about 3,568 | 5,141 | about 4,100 |

The Round 1 log gave 2,650 and 5,000 as hand estimates; the counted values above replace them (Minor 12). The Round 2 figures are hand estimates and should be counted.
