# Number update 2026-11-29: places in manuscript.qmd that no longer match the re-run analysis

Results-interpreter output (Part B). Line numbers refer to manuscript.qmd as committed in 614d8d8, before the UPDATE flags were inserted (the flags sit at the end of the same lines, so the numbering is unchanged).

| Line | Quote (manuscript) | Manuscript | Now printed | Source | Kind |
|---|---|---|---|---|---|
| 22 | "We analysed 9,831 CAT-style creativity ratings of 3,841 football actions by 25 raters" | 9,831 / 3,841 / 25 | 10,856 / 3,843 / 34 | tbl-design-summary (N2) | number only |
| 22 | "Single-rating agreement was modest (Krippendorff's ordinal α = .402)" | .402 | 0.386 | tbl-reliability-overview (N3) | number only |
| 22 | "Cronbach's α calculated for 18 usable raters was .959" | 18; .959 | 19; 0.963 | tbl-naive-indices (N3) | number only |
| 22 | "actually obtained was .695, compared with .970 for a hypothetical full panel" | .695; .970 | 0.706; 0.978 | tbl-grm-reliability-ci (N3) | number only |
| 22 | "increased from .526 with one rating to .832 with four ratings" | .526; .832 | 0.516; 0.829 | tbl-grm-reliability-projection (N3) | number only (k = 4 is still the first ≥ .80) |
| 85 | "CAT-style creativity ratings of football actions given by 25 raters" | 25 | 34 | tbl-design-summary | number only |
| 105 | "The second pool comprised raters R23–R27 and R30." | R23–R27, R30 | Retained raters now also include R22 and R31–R38. The notebooks do not give pool membership. | tbl-design-summary / all rater tables | wording affected: the list of retained raters by pool is incomplete |
| 105 | "The final data comprised 25 raters, pseudonymised as R01–R19, R23–R27 and R30" | 25; R01–R19, R23–R27, R30 | 34; R01–R19, R22–R27, R30–R38 | tbl-design-summary; rater tables | wording affected: the ID ranges change |
| 105 | "the gaps in the numbering arise because five raters were excluded" | five | four (R20, R21, R28, R29) | tbl-excluded-raters | wording affected: count and the explanation of the gaps |
| 105 | "The raters gave between 47 and 1,174 ratings each" | 47–1,174 | 17–1,174 | tbl-design-summary | number only |
| 125 | "The raw export contained 11,323 rows." | 11,323 | 12397 | tbl-cleaning-log (N0) | number only |
| 125 | (same paragraph; no merge step mentioned) | — | New first step merge_rater_accounts: 200 rows from 1 duplicate account relabelled, 0 rows removed | tbl-cleaning-log (N0) | wording affected: the cleaning sequence now has an extra step |
| 125 | "The 1,432 ratings marked "action not recognised" were removed" | 1,432 | 1479 | tbl-cleaning-log | number only |
| 125 | "Twenty-six rater–product pairs had been entered more than once" | 26 | 30 (one conflicting, unchanged) | tbl-design-summary | number only |
| 125 | "which removed 27 rows. This left 9,863 ratings by 30 raters." | 27; 9,863; 30 | 31; 10886; 38 | tbl-cleaning-log; N0 stdout | number only |
| 127 | "R20 (13 ratings), R21 (9), R22 (2), R28 (7) and R29 (1), together 32 ratings" | R22 listed; 32 | R22 not excluded; R20 13, R21 9, R28 7, R29 1; 30 ratings | tbl-excluded-raters; tbl-design-summary | wording affected: R22 must be removed from the list |
| 129 | "9,831 ratings of 3,841 products by 25 raters" | 9,831/3,841/25 | 10,856/3,843/34 | tbl-design-summary | number only |
| 129 | "Products received a mean of 2.559 ratings … harmonic mean 1.819" | 2.559; 1.819 | 2.825; 1.958 | tbl-design-summary | number only |
| 129 | "and 857 products received a single rating" | 857 | 802 | tbl-design-summary | number only |
| 129 | "had a fill of .102" | .102 | 0.083 | tbl-design-summary | number only |
| 129 | "23 of the 300 rater pairs had no product in common" | 23 of 300 | 90 of 561 | tbl-design-summary | number only |
| 129 | "median overlap of rater pairs was 22.5 products" | 22.5 | 10 | tbl-design-summary | number only |
| 129 | "Eight raters left at least one category unused" | 8 | 13 | tbl-design-summary; tbl-category-usage | number only |
| 129 | "category 7 was never used by R01, R03, R06, R18, R25 and R26" | 6 raters | Category 7 is unused by R01, R03, R06, R18, R25, R26, R34 and R35 (only 7), and also by R38 (1;7) and R37 (5;6;7). R33 never used category 1, and R38 never used 1 either. | tbl-category-usage | wording affected: the list of raters and categories is incomplete |
| 129 | "R17 and R27 have four thresholds, R01, R03, R06, R18, R25 and R26 five" | 4: R17, R27; 5: six raters | 3: R37. 4: R17, R27, R38. 5: R01, R03, R06, R18, R25, R26, R33, R34, R35. | tbl-grm-rater-parameters | wording affected: there is a new three-threshold category and the lists change |
| 141 | "a Bayesian information criterion (BIC) within 0.416 of the lowest" | 0.416 | 149.391 | tbl-model-fit | wording affected: "within 0.416" presented the BIC as a near-tie, which no longer holds |
| 145 | "Its degrees of freedom (110) lie below the formula value … = 120" | 110; 120 | 147; 165 | tbl-lr-tests | number only |
| 149 | "(256 of the 300 pairs were computable)" | 256 of 300 | 411 of 561 | N3 stdout at tbl-grm-q3-flagged; tbl-design-summary | number only |
| 149 | "and 23 of the 300 pairs share no products" | 23 of 300 | 90 of 561 | tbl-grm-global-fit | number only |
| 153 | "53 draws were rejected" | 53 | 170 | tbl-grm-reliability-ci | number only |
| 157 | "why seven raters (R26, R12, R19, R14, R02, R27, R17) were not usable" | 7 raters | 15: R37;R38;R26;R35;R36;R33;R34;R31;R22;R12;R19;R14;R02;R27;R17 | tbl-reliability-overview | wording affected: count and IDs (inside a FILL IN marker) |
| 157 | "513 of the 1,000 replications could be computed; in the other 487" | 513; 487 | 508; 492 | tbl-reliability-overview; tbl-naive-indices | number only |
| 171 | "refitted with all raters who could be estimated (29 raters; R29 … could not be estimated)" | 29 | 37 | tbl-sensitivity-rater-exclusion | number only |
| 183 | "The GRM converged after 550 EM iterations" | 550 | 964 | tbl-grm-convergence | number only |
| 183 | "No rater's S-X² was significant (*p* from .362 to .601" | .362–.601 | 0.354 (R07) – 0.741 (R35) | tbl-grm-rater-fit | number only |
| 183 | "Infit ranged from 0.315 (R26) to 0.983 (R18)" | 0.315 R26 – 0.983 R18 | 0.278 R26 – 1.016 R38 | tbl-grm-rater-fit | wording affected: the rater at the maximum changes |
| 183 | "outfit from 0.303 (R26) to 0.973 (R18), all below 1" | 0.303 R26 – 0.973 R18; "all below 1" | 0.202 R37 – 1.005 R38. R38 is above 1 on infit and outfit. | tbl-grm-rater-fit | wording affected: "all below 1" no longer holds, and both extreme raters change |
| 183 | "14 raters were flagged in @tbl-rater-overview, all for values below 0.7" | 14 | 17 daggers (count read off, not printed); all below 0.7 | tbl-rater-overview | number only |
| 183 | "(for R15 and R01, whose outfit appears as 0.70 there, … 0.697 and 0.698)" | R15/R01 flagged at 0.70 | R15 and R01 are no longer flagged (0.79/0.71 and 0.74/0.71; outfit 0.708 and 0.713) | tbl-rater-overview; tbl-grm-rater-fit | wording affected: the parenthetical no longer applies |
| 183 | "The mean Q3 over the 256 computable pairs was −.188, and 36 pairs were flagged" | 256; −.188; 36 | 411; -0.182; 37 | N3 stdout at tbl-grm-q3-flagged | number only |
| 183 | "eight deviated negatively and two (R09–R23 and R17–R24) positively, and R02 was part of five" | 8 neg / 2 pos; R02 in 5 | 6 negative; 4 positive (R09–R23, R13–R32, R17–R24, R10–R11); R02 in 3 | tbl-grm-q3-flagged | wording affected: counts and the named pairs |
| 183 | "Refitting the GRM with 29 raters (9,862 ratings, 3,842 products)" | 29; 9,862; 3,842 | 37; 10,885; 3,844 | tbl-sensitivity-rater-exclusion | number only |
| 183 | "correlated at *r* = .99997 … over the 3,841 common products … 0.16518" | .99997; 3,841; 0.16518 | 0.99998; 3,843; 0.15639 | tbl-sensitivity-rater-exclusion | number only |
| 187 | "The empirical reliability of the obtained scores was .695 [.673, .711]" | .695 [.673, .711] | 0.706 [0.686, 0.719] | tbl-grm-reliability-ci | number only |
| 187 | "was .970 [.966, .973], with a grid check of .970" | .970 [.966, .973]; .970 | 0.978 [0.975, 0.981]; 0.978 | tbl-grm-reliability-ci; tbl-grm-reliability-summary | number only |
| 187 | "was .959 [.931, .970] (18 raters, 1,948 products)" | .959 [.931, .970]; 18; 1,948 | 0.963 [0.937, 0.972]; 19; 1,950 | tbl-naive-indices | number only |
| 187 | "rests on the 513 of 1,000 bootstrap replications" | 513 | 508 | tbl-reliability-overview | number only |
| 187 | "was .402 [.375, .427] (25 raters, 2,984 products)" | .402 [.375, .427]; 25; 2,984 | 0.386 [0.361, 0.407]; 34; 3,041 | tbl-naive-indices | number only |
| 191 | "Mean rel~post~ was .526 for the 857 products with one rating, .703 for the 2,227 with two" | .526/857; .703/2,227 | 0.516/802; 0.698/1,631 | tbl-grm-reliability-by-n | number only |
| 191 | ".770 for the 73 with three and .815 for the 93 with four" | .770/73; .815/93 | 0.763/644; 0.808/155 | tbl-grm-reliability-by-n | number only (k = 4 is still the first ≥ .80) |
| 191 | "It rose further to .955 at 14 ratings, with one exception: .915 at 10 ratings after .917 at nine" | .955; .915; .917; one exception | 0.956; 0.912; 0.918. Also flat at 12 → 13 (0.937, 0.937). | tbl-grm-reliability-by-n | wording affected: "rose further … with one exception" ignores the flat step at 12–13 |
| 191 | "No mean reached the model-based full-panel reliability of .970" | .970 | 0.978 (still not reached) | tbl-grm-reliability-ci | number only |
| 195 | "from .526 [.511, .538] at one rating to .702 [.691, .712] at two" | as quoted | 0.516 [0.504, 0.527]; 0.695 [0.682, 0.706] | tbl-grm-reliability-projection | number only |
| 195 | ".785 [.776, .793] at three, .832 [.825, .838] at four and .928 [.925, .932] at 10" | as quoted | 0.779 [0.770, 0.788]; 0.829 [0.821, 0.835]; 0.927 [0.924, 0.931] | tbl-grm-reliability-projection | number only |
| 195 | "inside the simulated 95% range at one, two and nine ratings, below it at three, four, five, seven, eight and 10" | inside 1, 2, 9; below 3, 4, 5, 7, 8, 10 | inside 1, 2, 7, 9; below 3, 4, 5, 8, 10 | tbl-grm-reliability-observed-vs-simulated | wording affected: k = 7 moves from below to inside |
| 195 | "and at its lower bound at six (.879)" | .879 | 0.878 (still equal to the lower bound 0.878) | same | number only |
| 199 | "the simulated reliability was .691 [.684, .699] (mean rel~post~ .693), next to the observed .695" | .691 [.684, .699]; .693; .695 | 0.703 [0.695, 0.710]; 0.704; 0.706 | tbl-grm-reliability-min-ratings; tbl-grm-reliability-ci | number only |
| 199 | "with 7,098 rater–product pairs added in 3,157 products (16,929 simulated ratings in total), it was .837 [.832, .842]" | 7,098; 3,157; 16,929; .837 [.832, .842] | 6,312; 3,077; 17,168; 0.833 [0.828, 0.837] | tbl-grm-reliability-min-ratings | number only |
| 201 | "rel~post~ had a median of .706 and an interquartile range of .195 (first and third quartiles .601 and .796)" | .706; .195; .601; .796 | 0.724; 0.201; 0.613; 0.814 | tbl-grm-reliability-summary | number only |
| 201 | "with values from .071 to .955" | .071–.955 | 0.075–0.967 | tbl-grm-reliability-summary | number only |
| 201 | "correlated at *r* = .947, and 274 products differed by more than .1" | .947; 274 | 0.951; 257 | tbl-grm-reliability-summary | number only |
| 205 | "Rater means ranged from 1.760 (R06) to 4.012 (R19)" | max 4.012 R19 | max 4.508 R31 | tbl-overview-rater-response-styles | wording affected: the rater at the maximum changes |
| 205 | "standard deviations from 1.022 (R01) to 1.841 (R02)" | max 1.841 R02 | max 2.030 R36 | same | wording affected: the rater at the maximum changes |
| 205 | "The share of ratings in the lowest category (1) ranged from .579 (R06) to .016 (R13)" | min .016 R13 | min 0.000 (R33, R38) | same | wording affected: the minimum rater(s) change |
| 205 | "the share in the highest category (7) was highest for R19 (.064)" | R19 .064 | R31 0.109 | same | wording affected: the rater changes |
| 205 | "highest for R13 (.799), followed by R18 (.764) and R12 (.735)" | R13, R18, R12 | R33 0.800, R13 0.799, R38 0.765 (then R18 0.764, R12 0.735) | same | wording affected: ranking |
| 205 | "category 1 received 2,278 ratings and category 2 received 2,501" | 2,278; 2,501 | 2498; 2713 | fig-overview-rating-distribution (N1 stdout) | number only |
| 205 | "category 7, which received 149" | 149 | 181 | same | number only |
| 209 | "Severity ranged from −1.005 (*SE* 0.059, R19) to 1.383 (*SE* 0.058, R06), a span of 2.388 logits" | −1.005 R19 (0.059); 1.383 (0.058); 2.388 | -1.320 R31 (0.067); 1.363 (0.057); 2.684 | N2 stdout at fig-m1-rater-severity | wording affected: the most lenient rater is now R31 |
| 209 | "R19 also had the highest and R06 the lowest raw mean" | R19 highest | R31 has the highest raw mean (4.508); R06 still the lowest | tbl-overview-rater-response-styles | wording affected: rater ID |
| 209 | "a higher severity (0.84 against 0.76, 0.68 and 0.80), the second-highest after R06" | 0.84; 0.68; 0.80; second-highest | 0.82; 0.67; 0.79 (0.76 unchanged). R14 is fourth-highest, after R06 1.36, R34 1.22 and R35 0.87. | tbl-rater-overview | wording affected: "second-highest" no longer holds |
| 213 | "Over all 25 raters, the first threshold $b_1$ ranged from −6.39 (R18, 55 ratings, *SE* 2.92)" | 25; −6.39; 2.92 | 34; -6.37; 2.88 | tbl-grm-rater-parameters | number only |
| 213 | "to 0.24 (R06, *SE* 0.05)" | 0.24 | 0.23 | same | number only |
| 213 | "the next lowest was −3.43 (R13, *SE* 0.49)" | R13 −3.43 (0.49) | R31 -3.70 (0.75) | same | wording affected: the rater changes |
| 213 | "and R06 was the only rater with a positive $b_1$" | only R06 | R06 0.23, R34 0.09 and R35 0.06 are positive | same | wording affected: "only" no longer holds |
| 213 | "from −0.68 ($b_1$) to 2.02 ($b_6$) for R02 and from −3.43 to 4.39 for R13" | −0.68; 2.02; −3.43; 4.39 | -0.69; 2.07; -3.31; 4.26 | same | number only |
| 217 | "It ranged from 0.65 (R18 …) to 4.17 (R26, 136 ratings, *SE* 1.49)" | max R26 4.17 (136, 1.49) | max R37 7.63 (21 ratings, 5.69). R26 is now 4.74 (168, 1.84). | same | wording affected: the maximum rater changes |
| 217 | "R06 3.15 (520 ratings, *SE* 0.45), R25 3.03 (138, *SE* 0.45), R12 2.91 (264, *SE* 0.50) and R27 2.85 (47, *SE* 0.82)" | as quoted | R06 3.26 (0.46); R25 3.11 (0.46); R27 2.88 (0.81); R12 2.74 (0.43). Next come R30 2.70 and R35 2.68. | same | wording affected: the order changes (R27 is now above R12) |
| 217 | "the next lowest was R09 at 0.95 (400 ratings, *SE* 0.15)" | 0.95 | 0.97 (still R09) | same | number only |
| 217 | "The largest standard errors of $a$ belonged to R26 (1.49), R27 (0.82) and R30 (0.69, 47 ratings)" | R26, R27, R30 | R37 5.69, R26 1.84, R27 0.81 (then R35 0.77, R30 0.67) | same | wording affected: ranking and IDs |
| 221 | "ranged from 0.13 [0.00, 0.37] (R18) to 3.96 [0.66, 8.40] (R26)" | R18 [0.00, 0.37]; max R26 3.96 [0.66, 8.40] | R18 0.13 [0.01, 0.37]; max R37 7.32 [0.92, 19.10]. R26 is now 4.69 [0.61, 10.27]. | tbl-grm-rater-information-ci | wording affected: the maximum rater changes |
| 221 | "shares from .004 [.000, .011] (R18) to .112 [.021, .205] (R26)" | as quoted | R18 0.003 [0.000, 0.007]; max R37 0.143 [0.020, 0.306] | same | wording affected: the maximum rater changes |
| 221 | "The widest intervals belonged to R26, R27 and R30." | R26, R27, R30 | R37, R26, R27 (read off) | same | wording affected |
| 221 | "highest for R01 (2.850), R16 (2.550) and R06 (2.300)" | R01, R16, R06 | R01 2.850, R16 2.550, R32 2.450, R06 2.300 | tbl-grm-information-summary | wording affected: R32 enters the top three |
| 221 | "R06 contributed .001 of the panel information at $\theta = -2$ and .078 at $\theta = 2$" | .001; .078 | 0.000; 0.067 | same | number only |
| 221 | "largest shares at $\theta = -2$ came from R12 (.151), R24 (.107) and R15 (.105)" | R12, R24, R15 | R12 0.112, R10 0.095, R24 0.087 (R15 0.084 is fourth) | same | wording affected: ranking |
| 227 | "gave $\chi^2(110) = 878.581$" | χ²(110) = 878.581 | χ²(147) = 1,051.996 | tbl-lr-tests | number only |
| 227 | "AIC was lower for M2 (29,764.582 vs. 30,423.163)" | as quoted | 32,750.359 vs. 33,508.356 | tbl-model-fit | number only |
| 227 | "BIC was lower for M1 (30,617.021 vs. 30,646.324, a difference of 29.303)" | as quoted | 33,758.516 vs. 33,919.859; ΔBIC 161.343 | tbl-model-fit | number only |
| 227 | "The test of M2 against M3 … gave $\chi^2(24) = 177.440$" | χ²(24) = 177.440 | χ²(33) = 231.511 | tbl-lr-tests | number only |
| 227 | "AIC was lower for M3 (29,635.141 vs. 29,764.582)" | as quoted | 32,584.848 vs. 32,750.359 | tbl-model-fit | number only |
| 227 | "BIC was lower for M2 (30,646.324 vs. 30,666.967)" | as quoted | 33,919.859 vs. 33,960.730 | tbl-model-fit | number only |
| 227 | "The GRM had the lowest AIC (29,585.612) and SABIC (30,093.144)" | as quoted | 32,532.025; 33,208.849 | tbl-model-fit | number only |
| 227 | "same number of parameters as M3 (165), with a log-likelihood of −14,627.806 against −14,652.571" | 165; LLs | 220; -16,046.012 vs -16,072.424 | tbl-model-fit | number only |
| 227 | "lower than M3 by 49.530 on AIC and on SABIC" | 49.530 | 52.824 | tbl-model-fit (ΔAIC/ΔSABIC of M3) | number only |
| 227 | "On BIC, M1 (30,617.021) and the GRM (30,617.437) differed by 0.416" | 30,617.021; 30,617.437; 0.416 | 33,758.516; 33,907.907; 149.391 | tbl-model-fit | wording affected: the sentence presents a near-tie that no longer exists |
| 227 | "The four models had 31 (M1), 141 (M2), 165 (M3) and 165 (GRM) parameters" | 31/141/165/165 | 40/187/220/220 | tbl-model-fit | number only |
| 231 | "ranged from 0.298 (R18, *SE* 0.138) to 3.056 (R26, *SE* 1.372)" | 0.298; max R26 3.056 (1.372) | 0.302; max R37 6.343 (4.925) | tbl-discrimination-m3 | wording affected: the maximum rater changes |
| 231 | "with a median of 1.213, a ratio … of 10.254 and a standard deviation of 0.634" | 1.213; 10.254; 0.634 | 1.104; 21.034; 1.059 | tbl-discrimination-summary | number only |
| 231 | "Nine raters had unordered step parameters under M2 and eight under M3" | 9; 8 | 13; 14 (read off) | tbl-threshold-order | wording affected: counts, and M3 now exceeds M2 |
| 231 | "for R09 (infit 1.147, outfit 1.123), R17 (1.371, 1.182), R18 (1.233, 1.307) and R30 (1.136, 1.051)" | 4 raters; values | R09 1.213/1.186; R17 1.340/1.164; R18 1.213/1.306; R30 1.124/1.041. Also R35 1.220/1.004 and R36 1.156/1.055. | tbl-rater-fit-m1 | wording affected: the list is incomplete |
| 231 | "for R11, only the infit was above 1 (infit 1.011, outfit 0.954)" | 1.011; 0.954 | 1.001; 0.945 | tbl-rater-fit-m1 | number only |
| 231 | "R12 had the lowest values (0.259, 0.276" | 0.259; 0.276 | 0.276; 0.293 | tbl-rater-fit-m1 | number only |
| 233 | "For the 857 products with one rating, Kendall's $\tau_b$ was .773, and .076" | 857; .773; .076 | 802; 0.772; 0.077 | tbl-raw-mean-vs-grm | number only |
| 233 | "spanned on average 1.240 and at most 1.420" | 1.240; 1.420 | 1.215; 1.440 | same | number only |
| 233 | "For the 2,227 products with two ratings, $\tau_b$ was .818, .066 … 1.558 … 2.129" | 2,227; .818; .066; 1.558; 2.129 | 1,631; 0.813; 0.068; 1.511; 2.080 | same | number only |
| 233 | "For the 757 products with three or more ratings, the values were .861, .065, 0.507 and 1.306" | as quoted | 1,410; 0.802; 0.092; 0.646; 1.833 | same | number only |
| 233 | "Kendall's $\tau_b$ thus rose and the share of pairs in reversed order fell from one rating to two and to three or more" | monotone pattern | τ_b: 0.772 → 0.813 → 0.802 (falls at 3+). Reversed share: 0.077 → 0.068 → 0.092 (rises at 3+). | same | wording affected: neither trend is monotone any more |
| 239 | "M1 scores correlated at .978 (Pearson) and .980 (Spearman), and .188 … .040" | .978; .980; .188; .040 | 0.977; 0.978; 0.195; 0.042 | tbl-score-agreement | number only |
| 239 | "For M2, the correlations were .986 and .984, and .155 … .032" | as quoted | 0.984; 0.982; 0.172; 0.035 | same | number only |
| 239 | "for M3, they were .996 and .997, and .073 … .016" | as quoted | 0.996; 0.996; 0.086; 0.017 | same | number only |
| 239 | "Pearson correlations ranged from .982 to .993 and Spearman correlations from .985 to .996" | .982–.993; .985–.996 | 0.981–0.993; 0.983–0.996 | tbl-theta-correlations | number only |
| 239 | "was .663 for M1, .669 for M2, .682 for M3 and .695 for the GRM" | as quoted | 0.672; 0.679; 0.692; 0.706 | tbl-marginal-reliability-models | number only |
| 245 | "Across 3,841 actions rated in a sparse, CAT-style design" | 3,841 | 3,843 | tbl-design-summary | number only |
| 245 | "a consistency coefficient for a notional panel of 18 raters was high" | 18 | 19 | tbl-naive-indices | number only |
| 249 | "(.695 against a model-based full-panel reliability of .970)" | .695; .970 | 0.706; 0.978 | tbl-grm-reliability-ci | number only |
| 249 | "simulated reliability was .691 for the actual assignment … and .837 once every action" | .691; .837 | 0.703; 0.833 | tbl-grm-reliability-min-ratings | number only |
| 249 | "and it reached .928 with 10 ratings per action" | .928 | 0.927 | tbl-grm-reliability-projection | number only |
| 249 | "Krippendorff's alpha of .402, against a pairwise Cronbach's alpha of .959 … rests on 18 raters" | .402; .959; 18 | 0.386; 0.963; 19 | tbl-naive-indices | number only |
| 251 | "one or two ratings per action gave limited precision in these data (mean rel~post~ .526 and .703)" | .526; .703 | 0.516; 0.698 | tbl-grm-reliability-by-n | number only |
| 251 | "The observed means reached .80 at four ratings (.815, 93 products)" | .815; 93 | 0.808; 155 | tbl-grm-reliability-by-n | number only |
| 251 | "the observed means lay at or below the simulated range, except at nine ratings" | exception: 9 | exceptions: 7 and 9 (inside) | tbl-grm-reliability-observed-vs-simulated | wording affected: one more exception |
| 253 | "on a 7-point scale, given by 25 raters" | 25 | 34 | tbl-design-summary | number only |
| 255 | "took 7,098 further ratings in 3,157 of the 3,841 actions, that is, 16,929 ratings instead of 9,831" | 7,098; 3,157; 3,841; 16,929; 9,831 | 6,312; 3,077; 3,843; 17,168; 10,856 | tbl-grm-reliability-min-ratings; tbl-design-summary | number only |
| 255 | "for a simulated reliability of .837 instead of .691" | .837; .691 | 0.833; 0.703 | tbl-grm-reliability-min-ratings | number only |
| 259 | "Severity under M1 spanned 2.388 logits, from R19 to R06" | 2.388; R19 | 2.684; R31 | N2 stdout at fig-m1-rater-severity | wording affected: rater ID |
| 259 | "the least precise discrimination belonged to a rater with 136 ratings" | 136 (R26) | The least precise a is R37's (SE 5.69, 21 ratings). R26 has 168 ratings (SE 1.84). | tbl-grm-rater-parameters | wording affected: the point (a rater with many ratings is the least precise) no longer holds |
| 259 | "one rating by the most informative rater (3.96) … least informative (0.13) … from 0.66 to 8.40" | 3.96 [0.66, 8.40] | 7.32 [0.92, 19.10] (R37); least 0.13 unchanged | tbl-grm-rater-information-ci | number only (the rater behind the value changes from R26 to R37) |
| 261 | "Eight raters never used the top category" | 8 | 12 raters never used category 7 (R01, R03, R06, R17, R18, R25, R26, R27, R34, R35, R37, R38; read off) | tbl-category-usage | number only |
| 265 | "with a severity span of 2.388 logits" | 2.388 | 2.684 | N2 stdout at fig-m1-rater-severity | number only |
| 271 | "on BIC the GRM and M1 were practically tied (a difference of 0.416)" | 0.416; "practically tied" | 149.391 | tbl-model-fit | wording affected: "practically tied" no longer holds |
| 273 | "The M3 discriminations spanned 0.298 to 3.056, a ratio of 10.254" | 0.298; 3.056; 10.254 | 0.302; 6.343; 21.034 | tbl-discrimination-m3/-summary | number only |
| 273 | "the three raters with the lowest M3 discriminations (R18, R09 and R17) had M1 infit and outfit above 1" | R18, R09, R17 | The three lowest are R18, R09 and R31. R31's M1 infit/outfit are 0.958/0.954 (below 1). | tbl-discrimination-m3; tbl-rater-fit-m1 | wording affected: the claim no longer holds for the third rater |
| 273 | "the two raters with the highest M3 discriminations (R26 and R12) had the two lowest M1 infit values" | R26, R12 | The two highest M3 are R37 (6.343) and R26 (3.061). The two lowest M1 infits are R12 (0.276) and R26 (0.367); R37's is 0.437. | same | wording affected: the claim no longer holds |
| 275 | "Spearman's $\rho$ = .980 to .997" | .980–.997 | 0.978–0.996 | tbl-score-agreement | number only |
| 275 | "similar across the four models (.663 to .695)" | .663–.695 | 0.672–0.706 | tbl-marginal-reliability-models | number only |
| 275 | ".188 of products changed quintile under M1 … .040, and .073 under M3 … .016" | .188; .040; .073; .016 | 0.195; 0.042; 0.086; 0.017 | tbl-score-agreement | number only |
| 275 | "agreed at $\tau_b$ = .773 to .861 … with .065 to .076 of pairs in reversed order" | .773–.861; .065–.076 | 0.772–0.813; 0.068–0.092 | tbl-raw-mean-vs-grm | number only |
| 275 | "products with the same raw mean lay up to 2.129 apart" | 2.129 | 2.080 | tbl-raw-mean-vs-grm | number only |
| 275 | "agreement with the raw mean was lowest with one rating" | lowest at 1 rating | τ_b is lowest at 1 rating (0.772), but the reversed share is highest at 3+ (0.092) | tbl-raw-mean-vs-grm | wording affected: true by τ_b only, not by reversed share |
| 277 | "departed further from them where actions had few ratings" (CLAIM marker) | — | At 3+ ratings τ_b (0.802) is below 2 ratings (0.813), and the reversed share is highest (0.092) | tbl-raw-mean-vs-grm | wording affected: a number-dependent claim no longer matches the monotone pattern |
| 284 | "(see @tbl-reliability-overview: .695 against a pairwise Cronbach's alpha of .959, which rests on 18 raters" | .695; .959; 18 | 0.706; 0.963; 19 | tbl-reliability-overview | number only |
| 284 | "and a model-based full-panel reliability of .970; Krippendorff's alpha .402)" | .970; .402 | 0.978; 0.386 | same | number only |
| 285 | "one or two ratings gave .526 and .703 here" | .526; .703 | 0.516; 0.698 | tbl-grm-reliability-by-n | number only |
| 287 | "some parameters of raters with about 50 ratings were very imprecise, yet the least precise discrimination belonged to a rater with 136 ratings" | 136; "about 50" | The least precise a is R37's (21 ratings, SE 5.69). R26 has 168. The fewest ratings are now 17 and 21. | tbl-grm-rater-parameters | wording affected: the contrast no longer holds |
| 302 | "Local dependence was flagged for 36 rater pairs, with R02 in five of the 10 pairs listed" | 36; five | 37; three | N3 stdout; tbl-grm-q3-flagged | number only |
| 304 | "the thresholds of R18 and the discriminations of R26, R27 and R30; three of these four raters had about 50 ratings, but R26 had 136" | R26, R27, R30; 136 | The largest a SEs are R37 (5.69, 21 ratings), R26 (1.84, 168), R27 (0.81), R35 (0.77), R30 (0.67). R26 has 168. | tbl-grm-rater-parameters | wording affected: IDs and counts |
| 304 | "because 487 of the 1,000 bootstrap replications could not be computed" | 487 | 492 | tbl-naive-indices | number only |
| 312 | "the reliability of the action scores actually obtained (.695) lay far below that of a hypothetical complete panel (.970)" | .695; .970 | 0.706; 0.978 | tbl-grm-reliability-ci | number only |

**Values that match or are unchanged (listed for completeness, not mismatches):**
- Crossed-block alpha .785 [.736, .823], 3 raters and 270 products (lines 187 and 286).
- Smallest k = 4 (lines 22, 195, 245, 249, 255, 285, 312).
- Entropy 1.191 (R06) to 1.903 (R09; 3.643) (line 205).
- Lowest middle share R06 .192 (line 205).
- The R14 raw means 2.22/2.16/2.08/2.06 and R01's severity 0.76 (line 209).
- GRM a minimum R18 0.65 (0.26) (line 217).
- θ at maximum: R01 2.850 is highest and R13 −0.600 lowest (line 221).
- Only R17's infit and R18's outfit are above 1.3 under M1 (line 231).
- M1 re-estimated with the default grid correlates 1.000 with M1 (line 239).
- R04's out-of-range 0.0, the one conflicting duplicate and one product dropped (lines 125–127).
- 61 quadrature points, tolerance 10⁻⁴, 50 replications × 2,000, seed 20260713 (lines 141 and 161).
- R27 is the only internal gap.
- R29 is still not estimable in the refit.

**Numbers in the manuscript that could not be verified as computed values in the fresh outputs:**
- Line 149, "About 90% of the cells were imputed". This exists only as hard-coded note text in N3 and is not computed. With mean ratings per product now 2.825, it was not recomputed.
- Lines 149 and 302, "with about two ratings per product". This is also hard-coded note text. The printed mean is now 2.825 (2.82 in the N1 stdout).
- Line 183, the count "14 raters were flagged". No count is printed in any notebook; it was derived before and is 17 when read off now.
- Line 157, the crossed-block raters (inside the FILL IN marker). Their IDs are not printed in any notebook.
- Line 255, "each further rating added less than the one before". This is not printed. It is consistent with the printed projection values when read off.
- Line 209, "the second-highest after R06" (now fourth), and the comparison claims in lines 273 and 275. These are not printed and were read off tables.
- Line 105, pool membership of raters (R01–R19 first pool, R23–R27 and R30 second pool). It is not in any notebook, and no notebook assigns R22 or R31–R38 to a pool.


## Addendum: values from `tbl-model-fit` after the reformat to one decimal (these replace the three-decimal "now printed" values above for lines 141, 227 and 271)

| Line | Quote | Value now printed (one-decimal form) | Source |
|---|---|---|---|
| 141 | "a Bayesian information criterion (BIC) within 0.416 of the lowest" | GRM ΔBIC 149.4 | cell mfdelta01 |
| 227 | "AIC was lower for M2 (29,764.582 vs. 30,423.163)" | M2 32,750.4 vs. M1 33,508.4 | tbl-model-fit |
| 227 | "BIC was lower for M1 (30,617.021 vs. 30,646.324" | M1 33,758.5 vs. M2 33,919.9 | tbl-model-fit |
| 227 | "a difference of 29.303" (M2 − M1 on BIC) | 161.3, printed as M2's ΔBIC because M1 is best on BIC | cell mfdelta01 |
| 227 | "AIC was lower for M3 (29,635.141 vs. 29,764.582)" | M3 32,584.8 vs. M2 32,750.4 (the M2 − M3 AIC difference is not printed and the manuscript does not cite one) | tbl-model-fit |
| 227 | "BIC was lower for M2 (30,646.324 vs. 30,666.967)" | M2 33,919.9 vs. M3 33,960.7 (the M3 − M2 BIC difference is not printed and the manuscript does not cite one) | tbl-model-fit |
| 227 | "The GRM had the lowest AIC (29,585.612) and SABIC (30,093.144)" | AIC 32,532.0; SABIC 33,208.8 | tbl-model-fit (also printed as 32,532.025 / 33,208.849 in tbl-grm-convergence, N3) |
| 227 | "same number of parameters as M3 (165)" | 220 | tbl-model-fit |
| 227 | "a log-likelihood of −14,627.806 against −14,652.571" | GRM -16,046.0 vs. M3 -16,072.4 | tbl-model-fit (the GRM value is also printed as -16,046.012 in tbl-grm-convergence) |
| 227 | "lower than M3 by 49.530 on AIC and on SABIC" | 52.8 on AIC and 52.8 on SABIC, printed as M3's ΔAIC and ΔSABIC because the GRM is best on both | cell mfdelta01 |
| 227 | "On BIC, M1 (30,617.021) and the GRM (30,617.437)" | M1 33,758.5; GRM 33,907.9 | tbl-model-fit |
| 227 | "differed by 0.416" (GRM − M1 on BIC) | 149.4, printed as the GRM's ΔBIC because M1 is best on BIC | cell mfdelta01 |
| 227 | "31 (M1), 141 (M2), 165 (M3) and 165 (GRM) parameters" | 40 / 187 / 220 / 220 | tbl-model-fit |
| 271 | "practically tied (a difference of 0.416)" | GRM ΔBIC 149.4 | cell mfdelta01 |

No other line in manuscript.qmd cites a `tbl-model-fit` or delta number. Line 145 says only "with the difference to the best model on each criterion", which has no value. Line 302 says only that BIC disagreed with the LR tests and AIC, also with no value.

None of the model-pair differences the manuscript cites requires an unprinted value. Every one of them (M2 − M1 on BIC, GRM − M1 on BIC, M3 − GRM on AIC and SABIC) is a difference to the best model on that criterion, so `mfdelta01` prints it. I searched all notebooks under data-analysis/ for Δ/delta AIC/BIC/SABIC: no other output prints any information-criterion difference.

The `tbl-lr-tests` rows (line 227: χ²(147) = 1,051.996 and χ²(33) = 231.511, both p < .001; line 145: df 147 and 165) are unchanged, because N3 still prints them in exactly that form.
