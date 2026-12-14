suppressMessages(source("R/jrt_functions.R"))
score_ordering <- function(alt, ref) {
  stopifnot(length(alt) == length(ref), all(is.finite(alt)), all(is.finite(ref)))
  dx <- sign(outer(alt, alt, "-")); dr <- sign(outer(ref, ref, "-"))
  up <- upper.tri(dx); eligible <- up & dx != 0; n_el <- sum(eligible)
  n_rev <- sum(eligible & dx * dr < 0); n_rt <- sum(eligible & dr == 0)
  tibble(n_products = length(alt), kendall_tau_b = cor(alt, ref, method = "kendall"),
         share_strict_reversal = if (n_el) n_rev / n_el else NA_real_, n_pairs_eligible = n_el, n_strict_reversal = n_rev,
         n_ref_tie = n_rt, share_ref_tie = if (n_el) n_rt / n_el else NA_real_, n_pairs_total = sum(up), n_alt_tie = sum(up & dx == 0))
}
# --- unit tests incl. ties, against a brute-force loop and a manual tau-b
brute <- function(a, r) { n <- length(a); el <- rv <- rt <- C <- D <- ta <- tr <- 0
  for (i in 1:(n - 1)) for (j in (i + 1):n) { sa <- sign(a[i] - a[j]); sr <- sign(r[i] - r[j])
    if (sa != 0) { el <- el + 1; if (sr == 0) rt <- rt + 1 else if (sa != sr) rv <- rv + 1 }
    if (sa == 0) ta <- ta + 1; if (sr == 0) tr <- tr + 1; if (sa * sr > 0) C <- C + 1; if (sa * sr < 0) D <- D + 1 }
  n0 <- n * (n - 1) / 2; c(el = el, rv = rv, rt = rt, tau = (C - D) / sqrt((n0 - ta) * (n0 - tr))) }
set.seed(1); ok <- TRUE
for (t in 1:200) { n <- sample(5:40, 1); a <- sample(1:6, n, TRUE) / sample(1:3, 1); r <- round(rnorm(n), sample(0:2, 1))
  if (length(unique(a)) < 2 || length(unique(r)) < 2) next
  s <- score_ordering(a, r); b <- brute(a, r)
  ok <- ok && s$n_pairs_eligible == b["el"] && s$n_strict_reversal == b["rv"] && s$n_ref_tie == b["rt"] && abs(s$kendall_tau_b - b["tau"]) < 1e-12 }
cat("unit tests (200 random samples with ties in both scores) pass:", ok, "\n")
x <- score_ordering(c(1, 1, 2, 3), c(0, 5, 0, 1)); cat("toy: alt (1,1,2,3), ref (0,5,0,1): eligible", x$n_pairs_eligible, "reversals", x$n_strict_reversal, "ref ties", x$n_ref_tie, " [expected 5, 2, 1]\n")
# --- data
wide_df <- read_csv(file.path(DIRS$data, "ratings_wide.csv"), show_col_types = FALSE, col_types = cols(product_id = "c", .default = "i"))
wide <- as.matrix(wide_df[, -1]); rownames(wide) <- wide_df$product_id
m1 <- readRDS(file.path(DIRS$models, "m1_rm_facets.rds")); mm <- lapply(c(M2_PCM = "m2_pcm", M3_GPCM = "m3_gpcm", GRM = "grm"), function(f) readRDS(file.path(DIRS$models, paste0(f, ".rds"))))
ids <- rownames(wide); stopifnot(!anyDuplicated(ids), setequal(ids, as.character(m1$person$pid)), nrow(m1$person) == length(ids))
for (m in mm) stopifnot(nrow(extract.mirt(m, "data")) == length(ids))
sc <- tibble(product_id = ids, n_ratings = rowSums(!is.na(wide)), raw_mean = rowMeans(wide, na.rm = TRUE) + SCALE_MIN,
             M1_RSM = m1$person$EAP[match(ids, as.character(m1$person$pid))],
             M2_PCM = eap_scores(mm$M2_PCM)[, "F1"], M3_GPCM = eap_scores(mm$M3_GPCM)[, "F1"], GRM = eap_scores(mm$GRM)[, "F1"])
ps <- read_csv("results/supplement/product_scores.csv", show_col_types = FALSE, col_types = cols(product_id = "c"))
stopifnot(identical(ps$product_id, sc$product_id), max(abs(ps$theta_eap - sc$GRM)) < 1e-10, identical(as.integer(ps$n_ratings), as.integer(sc$n_ratings)))
grp <- ifelse(sc$n_ratings >= 3, "3+", as.character(sc$n_ratings))
res <- bind_rows(lapply(c("raw_mean", "M1_RSM", "M2_PCM", "M3_GPCM"), function(a) bind_rows(lapply(c("1", "2", "3+", "all"), function(g) {
  i <- if (g == "all") rep(TRUE, nrow(sc)) else grp == g
  score_ordering(sc[[a]][i], sc$GRM[i]) %>% mutate(comparison = paste(a, "vs GRM"), n_ratings_group = g, .before = 1) }))))
res <- res %>% select(comparison, n_ratings_group, n_products, kendall_tau_b, share_strict_reversal, n_pairs_eligible, n_strict_reversal, n_ref_tie, share_ref_tie, n_pairs_total, n_alt_tie)
print(as.data.frame(res), digits = 7)
write_csv(res, file.path(Sys.getenv("OUT"), "score_ordering_common.csv"))
cat("unique values: raw", length(unique(sc$raw_mean)), " M1", length(unique(sc$M1_RSM)), " M2", length(unique(sc$M2_PCM)), " M3", length(unique(sc$M3_GPCM)), " GRM", length(unique(sc$GRM)), " of", nrow(sc), "\n")
cat("M1/M2 ties by group (identical score to machine precision):\n"); print(sapply(c("M1_RSM","M2_PCM","M3_GPCM","GRM"), function(a) tapply(sc[[a]], grp, function(v) sum(duplicated(v)))))
cat("near-ties in GRM: pairs with |diff| < 1e-8 but not exactly equal, all products:", {d <- abs(outer(sc$GRM, sc$GRM, "-")); sum(d[upper.tri(d)] < 1e-8 & d[upper.tri(d)] > 0)}, "; exactly equal pairs:", sum(d[upper.tri(d)] == 0), "\n")
old <- read_csv("results/main/raw_mean_vs_grm.csv", show_col_types = FALSE)
cat("legacy raw table: tau", old$kendall_tau_b, " discordant", old$share_discordant_pairs, "\n")
