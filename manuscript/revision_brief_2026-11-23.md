# Revision brief (2026-11-23): JCB retargeting, Route B, writing-only pass

**Authoritative instructions:** `../01_manuscript_revision_instructions_JCB.md` (read in full) and `../03_proposed_abstract.md`. This brief only fixes scope and pipeline details. Where this brief, the 01 file or the 03 file conflicts with `revision_brief_2026-11-09.md` or `revision_brief_2026-11-21.md`, the newer files win. The 11-21 rules on numbers, sources and stale strings still apply.

**Target venue:** *The Journal of Creative Behavior* (not CRJ, despite `paper.config.yml`). The audience is creativity measurement researchers, and football is a substantive product class.

**Baseline:** commit `b1ace6c` (`manuscript/manuscript.qmd` as of 2026-11-23, with the author's own edits to the author block and prose). Preserve the author's edits.

## A. Scope

Rewrite:
1. **YAML `abstract:`**: use the copy-ready abstract in `03_proposed_abstract.md` verbatim, unless a number in it differs from the manuscript; if one does, the manuscript wins and you log it.
2. **YAML `keywords:`**: replace with the list in 03 (`creative actions; consensual assessment technique; judge response theory; creativity assessment; rater heterogeneity; reliability; sparse ratings; football`).
3. **Introduction**: follow 01 §3.1–3.5 (shorter motivation; estimand distinction up front; compact comparison of the literature on rater numbers; renamed and rebuilt Route-B section that acknowledges nonverbal CAT precedents first; shorter JRT section citing Myszkowski & Storme, Primi, Forthmann, Goecke and Pellegrino as what already exists; reordered contributions with the two-sentence gap/aim before the RQs).
4. **Discussion**: follow 01 §4.1–4.6. Add an integrative opening of 100–160 words before RQ1. Revise RQ1, RQ2 and RQ3 as instructed. Retitle the design section `## Implications for assessing creative actions`. Reorder the limitations so that the missing cross-domain comparative design and the missing expertise assessment come near the top.
5. **Conclusion**: follow 01 §4.7.

Keep **unchanged**:
- The **title** and shorttitle (author decision: no title change in this pass).
- Method, Results and Supplementary Material. There are two exceptions: (a) make the "CAT-style" qualification prominent where 01 §2 asks for it, at most a sentence in Method; (b) fix factual inconsistencies with the abstract or Discussion that you find, and log each one.
- Every `{{< embed … >}}`, `@fig-*` and `@tbl-*` reference, label, citekey, callout structure and every open `[FILL IN: …]`, `[AUTHOR TO CONFIRM: …]` and `FI-*` marker. Do not resolve any of them silently. Tables are not changed (01 §4.5).

## B. Numbers

Do not re-run the interpreter. The only numbers you may use are those already in `manuscript.qmd`; the table in 01 §2 lists them, and it is drawn from the manuscript. Never introduce a number that is not already in the manuscript, except literature figures under C. Keep the different reliability types and data subsets separate (01 §2 flags). Reconcile the Limitations sentence "no confidence intervals exist for the agreement statistics" as 01 §2 instructs: intervals are reported for Krippendorff's α and for the pairwise Cronbach's α; the Cronbach interval is approximate, because 487 of 1,000 bootstrap replicates could not be computed; the response-style quantities have no intervals. Check the 487/1,000 figure against the Results text or notebook-derived text before using it, and if it is not in the manuscript, flag it instead.

## C. Literature

- Use existing citekeys. **`clements2018` has been added** to `~/drive/phd_library.bib` (Clements, Redding, Lefebvre Sell & May, 2018). All other keys named in 01 §5 and §7 exist: `long2022, myszkowski2019, primi2019, forthmann2025, goecke2024, pellegrino2025, silvia2008, kaufman2007, kaufman2008a, kaufman2013, hickey2001, stefanic2015, dollinger2005, zahno2023, ceh2022, stein1953, runco2012, orth2017, safardilha2019`. Do not invent keys. Cite only what you use; do not add sources indiscriminately (01 §5).
- **Local full texts** you may read to check figures: `../found_pdfs/` (zahno2023, stefanic2015, kaufman2007, silvia2008, long2022, barth2021, terai2026, vanhooijdonk2022, joode2023, rhodes1961, stein1953 …) and `../pdfs_to_import/` (forthmann2025, kaufman2008a, kaufman2013, hass2018 …). Also see `07_rater_number_evidence.md` and `06_web_literature.md`.
- For sources **without local full text** (hickey2001, goecke2024, pellegrino2025, clements2018, dollinger2005, ceh2022): state findings qualitatively. Insert a precise figure only where 01 marks it as verified, and otherwise add `[VERIFY: <what to check>]`. In particular, do not import Goecke's 40-judge / .822 / .731 / .742 figures, or Hickey's individual group values, without a `[VERIFY]` flag.
- **Forthmann et al. (2025):** their criterion (a correlation of .80 between estimated and true latent scores) is **not** our empirical marginal reliability of .80. Say so explicitly wherever the "four" is compared, and check how they define it against the PDF.
- Remove the broad cross-domain absence sentence ("We located no study … sport, music, mathematics, advertising or programming") or soften it as in 01 §3.2.
- Banned claims (01 §1, §3.3 terminology table, 03 notes): first CAT in sport, first nonverbal CAT, first JRT in creativity, first JRT rater-number study, "nonverbal products have never been rated", "time pressure lowers agreement", "four raters are enough", universal "CAT needs four judges". "Time-constrained" describes how the **action was produced**, never the judges.

## D. Analysis placeholders (01 §4.6)

Insert exactly these markers in bold, where 01 places them. Do not invent values, do not write conclusions as if the analyses were done, and do not remove the matching limitations:
- `**[ANALYSIS PENDING: matched classical/JRT reliability-by-k comparison]**` in the RQ1 Discussion
- `**[ANALYSIS PENDING: predictive raw-mean vs JRT comparisons]**` in RQ3 and in Limitations
- `**[ANALYSIS PENDING: k sensitivity to model constraints and parameter uncertainty]**` by the design recommendation
- `**[ANALYSIS PENDING: network/anchor design sensitivity]**` by the calibration-set recommendation

No G-study.

## E. Deliverables

1. `manuscript/manuscript.qmd`: the revised manuscript, written in full.
2. `manuscript/change_log_2026-11-23.md` with:
   (a) changes mapped to the original headings (Introduction subsections, Discussion subsections, Conclusion, abstract or keywords, any Method edits);
   (b) new or changed bibliography entries and citekeys added to or removed from the text;
   (c) unresolved verification issues: every `[VERIFY]` you added, every retained `FILL IN`/`FI-*`, and any number in 01 or 03 that did not match the manuscript;
   (d) the list of `ANALYSIS PENDING` markers and the paragraph each one sits in;
   (e) approximate word counts of the Introduction and Discussion before and after.

The 01 §6 checklist is the acceptance test. Psychology-journal English, APA style, no inflated novelty.
