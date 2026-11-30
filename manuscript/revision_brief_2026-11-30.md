# Revision brief 2026-11-30: apply the review of 30 Nov (JCB)

Targeted revision, NOT a full writing run. Ignore the outline workflow. Target journal: The Journal of Creative Behavior (JCB).

## Inputs
- `manuscript/_review_work/final_state.qmd`: the manuscript as it reads with all tracked changes accepted. One paragraph per line. **Line numbers in this file are the keys for your output.**
- `manuscript/05_review.md`: the review of 30 Nov. Apply §3 (issues), §4 (abstract), §5 (cut list) and §6 (spelling), with the author decisions below.
- `manuscript/03_findings.md`: the only source of study numbers.
- Literature PDFs: `found_pdfs/`, `pdfs_to_import/`; evidence file `manuscript/07_rater_number_evidence.md`.

## Author decisions (taken 30 Nov)
1. **Scoring model:** keep the GRM, justified a priori (cumulative link suits a unipolar amount scale, rater-specific discrimination and thresholds), not by fit. Report openly that BIC prefers M1 while the LR tests and AIC/SABIC favour the more flexible models. State that "four ratings" and the .706/.978 values are GRM-specific (review Major 1).
2. **Length: apply the full cut list (§5)**, including moving technical Method detail into the Supporting Information (Me4, Me5 and others marked "Moved") and compressing the L67 literature catalogue to about 200 words. The study-by-study figures from L67 move into a new supplementary table (columns: study, product/material, raters, criterion, reported figure), placed in the supplement under a new heading. The goal is a main text of about 9,000 words.
3. **Pending analyses:** cut or soften the claims the review marks as over-read (Majors 2 and 3), and add two new markers in the existing style `**\[ANALYSIS PENDING: ...\]**`: "refit and projection without R37 and R38" (Limitations, near L348) and "like-for-like ordering statistic for raw mean vs model scores" (near L301).
4. **Title:** shorten, along the lines of the review's proposal ("How many ratings does a creative football action need? Reliability and rater differences in sparse creativity ratings"). Adjust `shorttitle` (L3) if needed; it must stay under 50 characters.
5. **No** scope sentence on technical correctness / aesthetic appeal (review decision 5 rejected).

## Further rules
- **Abstract (L22):** rewrite to the review's specification (§4): eight claims in that order, declarative opening (no question), 200–220 words, British spelling, no citations. Keep it one line with its two leading spaces (YAML block scalar).
- **British English throughout:** "judgement(s)" (L22, 73, 77, 269, 307, 342), "per cent" (L177, L181), -ise forms. Keep "generalized partial credit model" and "generalizability" as technical names (they match the table captions).
- **Numbers:** change no study number. Use only numbers already in the text or in `03_findings.md`, in the printed precision. Literature figures: only as stated in the source PDF; if you cannot verify one, cut it to what is certain and add `[\[VERIFY: ...\]]{.mark}`.
- **Markers:** keep existing FILL IN / VERIFY / REVIEW / AUTHOR / ANALYSIS PENDING markers unless your edit resolves what they flag (the review resolves the two REVIEW markers in L67 and the UPDATE flag in L105; it also gives verdicts on all 13 CONFIRM markers in Major 7: remove a CONFIRM marker where the review accepts the claim or where you reword or cut it as the review says). Where a claim remains whose wording the author should still check, keep or set `[\[CONFIRM: ...\]]{.mark}`.
- **Introduction (L55–118):** may be edited for the review points (L67 catalogue, L105 count 25→34, I1–I5). The Introduction is otherwise the author's text: keep its argument and wording where the review does not ask for a change.
- **Citations and cross-references:** keep `@key`, `[@key]`, `@tbl-…`, `@fig-…` syntax. Narrative citations as `@key reported …`. Every table/figure that stays embedded must still be referenced at least once in the main text or the supplement text.
- **No CriticMarkup** (`{++ ++}`, `{-- --}`) anywhere; markup is handled mechanically afterwards.
- Do not change embed lines (`{{< embed … >}}`), YAML other than title/shorttitle/abstract, headings' cross-reference IDs, or the References heading.

## Output: one file, `manuscript/_review_work/updates.md`
Do NOT write any manuscript file. Blocks in ascending line order:

```
@@ L<n>
<complete new text of line n, as one single line>
```
- An empty block (nothing between `@@ L<n>` and the next `@@`) deletes line n.
- To add new paragraphs or lines (e.g. the supplementary table, a moved Method passage, a new heading), use
```
@@ AFTER L<n>
<new line 1>

<new line 2>
...
```
  Lines inside an AFTER block are inserted verbatim after line n (blank lines between paragraphs, as in the manuscript). A markdown table goes into an AFTER block with its caption line `: <caption> {#tbl-<id>}` directly below the table.
- After all blocks: `@@ NOTES` with (a) every CONFIRM / AUTHOR / VERIFY marker you left or added, with line; (b) review items you did not apply and why; (c) word count estimate per section after your edits; (d) references that no longer occur anywhere in the text (candidates for pruning the bibliography; do not edit the .bib).
