# Revision brief 2026-11-29: apply the data update (numbers and number-dependent wording)

This is NOT a full writing run. Ignore the outline workflow. The task is a targeted update of the paragraphs that carry an `[\[UPDATE TO DATA 2026-11-29 ...\]]{.mark}` flag.

## Situation

- The analysis was re-run on 2026-11-29: 10,856 ratings of 3,843 products by 34 raters (before: 9,831 / 3,841 / 25). Excluded raters are now R20, R21, R28, R29 (R22 is retained: one person had two app accounts, which are merged in a new first cleaning step).
- The only source of numbers is `manuscript/03_findings.md` (update 2026-11-29). `manuscript/number_update_2026-11-29.md` lists, per line of the working copy, what the text says and what is now printed.
- `tbl-model-fit` (Table 5) now prints ONE decimal and no delta columns. Values taken from it (log-likelihoods, AIC, BIC, SABIC) are cited with one decimal, exactly as in `03_findings.md`. A difference between two models is cited only if `03_findings.md` gives it as printed; otherwise describe the comparison without stating the difference (e.g. "BIC was lower for M1 (33,758.5 vs. 33,919.9)").
- The UPDATE flags on lines 141, 227 and 271 still quote the three-decimal model-fit values from before the table was reformatted. For these lines use the one-decimal values in `03_findings.md` (F2.3) and in the addendum at the end of `number_update_2026-11-29.md`. The differences the text cites (M2 − M1 on BIC, GRM − M1 on BIC, M3 − GRM on AIC and SABIC) are printed there as deltas to the best model: 161.3, 149.4, 52.8 and 52.8.
- Line 145 describes the model-fit table as showing "the difference to the best model on each criterion". The table no longer shows deltas; adjust that clause so that it does not promise them in the table.
- Never round, derive or reconstruct a value. If a sentence needs a value that `03_findings.md` does not contain, do not write the value; leave a short flag (see below).

## File to work from

`manuscript/_update_work/working_copy.qmd`: the current clean manuscript text with one flag at the end of each affected paragraph (45 flags). Each paragraph is one line; line numbers below refer to this file.

## What to change

Rewrite ONLY the 44 flagged lines outside the Introduction. The flag on line 85 (Introduction, "The present study") stays untouched: the Introduction is frozen, do not output anything for it. Line 22 is the abstract (one line inside the YAML block scalar; keep it a single line with its leading two spaces).

For each flagged line:
1. Replace every stale number, count, rater ID, range and ranking with the value in `03_findings.md`, in the precision printed there (APA style for the text as in the existing manuscript, e.g. ".706" for a reliability printed as 0.706, but no further rounding).
2. Where the flag says WORDING AFFECTED, rewrite the sentence so that it says what the new numbers support. Keep the paragraph's function, length and register; change as little as the numbers require.
3. Remove the UPDATE flag once the paragraph is fully updated.
4. Keep everything else in the line exactly as it is: citations, cross-references (`@tbl-...`, `@fig-...`), math, existing `[\[FILL IN: ...\]]{.mark}` / `[\[VERIFY: ...\]]{.mark}` markers, `**[ANALYSIS PENDING: ...]**` markers and `<!-- CLAIM ... -->` comments, unless the marker's own content is stale (then update the values inside it).

### Results (descriptive)
Results sentences report what is printed. No interpretation, no explanation of why a value changed, no reference to the earlier data.

### Method
- Line 125: add the account-merge step in one sentence in the cleaning sequence (accounts of the same person are unified before pseudonymisation; 200 rows of one duplicate account relabelled, no rows removed), with the values from `03_findings.md`.
- Line 105: update counts and ID ranges. Pool membership of R22 and R31–R38 is not in any output: leave a flag for the author for that part.
- Line 157 (inside a FILL IN marker): update the list of raters not usable for the pairwise alpha; the crossed-block rater IDs remain a FILL IN.
- Lines 149 and 302: "About 90% of the cells were imputed" and "about two ratings per product" are fixed note text, not computed values. Do not invent replacements: where the mean number of ratings per product is printed, cite it as printed; for the imputation share leave a flag.

### Discussion and Conclusion (interpretive; author's responsibility)
Several claims no longer hold. Rewrite them to what the numbers support, cautiously and without adding new interpretation, and put `[\[CONFIRM: <5-12 words on what changed>\]]{.mark}` directly after each rewritten claim so the author can check it:
- BIC: the GRM and M1 are no longer "practically tied" (lines 141, 227, 271). State the ordering of the models on each criterion as printed.
- The least precise discrimination now belongs to the rater with very few ratings (R37, 21 ratings); the earlier contrast "about 50 ratings ... yet a rater with 136 ratings" (lines 259, 287, 304) no longer holds.
- Raw mean vs GRM scores (lines 233, 275, 277): agreement is no longer monotone in the number of ratings (τ-b is lower and the reversed-pair share is highest for products with three or more ratings).
- M3 discriminations vs M1 fit (line 273): the pairing of lowest/highest M3 discriminations with M1 infit/outfit no longer holds as stated.
- "All below 1" for GRM infit/outfit (line 183) no longer holds.
- Observed vs simulated reliability (lines 195, 251): k = 7 is now inside the simulated range.
If a claim cannot be repaired from the findings without a decision by the author, keep the sentence, correct its numbers, and leave `[\[AUTHOR: <what needs deciding>\]]{.mark}`.

## Flags that may remain
Only two kinds of visible markers may be added: `[\[CONFIRM: ...\]]{.mark}` and `[\[AUTHOR: ...\]]{.mark}`. Keep them short. Escape square brackets inside a marker with backslashes, as in the existing markers. Do not use CriticMarkup (`{++ ++}`, `{-- --}`) anywhere; the tracked-changes markup is rebuilt mechanically afterwards.

## Output

Write exactly one file: `manuscript/_update_work/updates.md`. Do NOT write the manuscript itself. Format, one block per rewritten line, in ascending line order:

```
@@ L<line number in working_copy.qmd>
<the complete new text of that line, as one single line>
```

followed, after all blocks, by a section `@@ NOTES` with a short list: (a) every `CONFIRM` and `AUTHOR` marker you left, with its line; (b) any flagged item you could not resolve and why; (c) any value you needed that `03_findings.md` does not contain.

Each block must contain the full paragraph (it replaces the whole line), must be a single line without line breaks, and must not contain an UPDATE flag any more unless NOTES explains why it had to stay.
