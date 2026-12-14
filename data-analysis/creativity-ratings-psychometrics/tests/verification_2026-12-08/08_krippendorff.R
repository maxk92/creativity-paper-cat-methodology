suppressMessages(source("R/jrt_functions.R")); suppressPackageStartupMessages(library(irr))
# independent implementation from the definition (Krippendorff 2011), units x categories count matrix
ka_fast <- function(cnt) {  # cnt: units x C counts of each category
  m <- rowSums(cnt); cnt <- cnt[m >= 2, , drop = FALSE]; m <- m[m >= 2]
  o <- crossprod(cnt, cnt / (m - 1)); diag(o) <- colSums(cnt * (cnt - 1) / (m - 1))
  nc <- rowSums(o); n <- sum(nc); C <- length(nc)
  cum <- cumsum(nc); d2 <- outer(seq_len(C), seq_len(C), function(c, k) { lo <- pmin(c, k); hi <- pmax(c, k); (cum[hi] - cum[lo] + (nc[lo] - nc[hi]) / 2 + nc[hi] - nc[hi])^2 })
  # ordinal metric: (sum_{g=c}^{k} n_g - (n_c + n_k)/2)^2
  d2 <- outer(seq_len(C), seq_len(C), Vectorize(function(c, k) { if (c == k) 0 else { lo <- min(c, k); hi <- max(c, k); (sum(nc[lo:hi]) - (nc[lo] + nc[hi]) / 2)^2 } }))
  1 - (n - 1) * sum(o * d2) / sum(outer(nc, nc) * d2)
}
counts <- function(x_units_by_raters, levels) t(apply(x_units_by_raters, 1, function(r) tabulate(match(r, levels), length(levels))))
ex <- rbind(A = c(1,2,3,3,2,1,4,1,2,NA,NA,NA), B = c(1,2,3,3,2,2,4,1,2,5,NA,3), C = c(NA,3,3,3,2,3,4,2,2,5,1,NA), D = c(1,2,3,3,2,4,4,1,2,5,1,NA))
cat(sprintf("Krippendorff (2011) worked example: irr ordinal %.4f, independent %.4f (published .815); irr nominal %.4f (published .743); interval %.4f (published .849)\n",
            kripp.alpha(ex, "ordinal")$value, ka_fast(counts(t(ex), 1:5)), kripp.alpha(ex, "nominal")$value, kripp.alpha(ex, "interval")$value))
wide_df <- read_csv(file.path(DIRS$data, "ratings_wide.csv"), show_col_types = FALSE, col_types = cols(product_id = "c", .default = "i"))
w17 <- as.matrix(wide_df[, -1]) + 1L; cnt <- counts(w17, 1:7)
cat(sprintf("data: irr %.10f | independent %.10f | pairable units %d | pairable values %d\n", kripp.alpha(t(w17), "ordinal")$value, ka_fast(cnt), sum(rowSums(cnt) >= 2), sum(cnt[rowSums(cnt) >= 2, ])))
cat(sprintf("interval-metric alpha for comparison: %.4f; nominal %.4f\n", kripp.alpha(t(w17), "interval")$value, kripp.alpha(t(w17), "nominal")$value))
# full bootstrap with the independent implementation, same seed and index stream as the pipeline
set.seed(SEED); t0 <- Sys.time(); boot <- vapply(1:1000, function(b) ka_fast(cnt[sample.int(nrow(cnt), replace = TRUE), , drop = FALSE]), numeric(1))
cat(sprintf("independent bootstrap (1000, seed %d): 2.5%% %.6f, 97.5%% %.6f, mean %.6f, sd %.6f, NA %d  [%.1f s]\n", SEED, quantile(boot, .025), quantile(boot, .975), mean(boot), sd(boot), sum(is.na(boot)), as.numeric(Sys.time() - t0, units = "secs")))
saveRDS(boot, file.path(Sys.getenv("OUT"), "kripp_boot_independent.rds"))
# 3 spot checks of irr on the same resamples
set.seed(SEED); for (b in 1:3) { idx <- sample.int(nrow(cnt), replace = TRUE); cat(sprintf("  replicate %d: irr %.10f independent %.10f\n", b, kripp.alpha(t(w17)[, idx], "ordinal")$value, boot[b])) }
