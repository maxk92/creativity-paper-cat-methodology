# Standalone Krippendorff bootstrap: same algorithm, seed and schema as R/02_comparison.R section C
source("R/jrt_functions.R"); suppressPackageStartupMessages(library(irr))
out <- commandArgs(TRUE)[1]
wide_df <- read_csv(file.path(DIRS$data, "ratings_wide.csv"), show_col_types = FALSE, col_types = cols(product_id = "c", .default = "i"))
wide <- as.matrix(wide_df[, -1]); wide17 <- wide + SCALE_MIN
N_BOOT <- 1000L
rel_data <- t(wide17)
ka <- irr::kripp.alpha(rel_data, method = "ordinal")$value
set.seed(SEED)
boot <- vapply(seq_len(N_BOOT), function(b) {
  idx <- sample.int(ncol(rel_data), replace = TRUE)
  tryCatch(irr::kripp.alpha(rel_data[, idx], method = "ordinal")$value, error = function(e) NA_real_)
}, numeric(1))
saveRDS(boot, file.path(out, "kripp_boot_draws.rds"))
krippendorff <- tibble(
  method = "ordinal", alpha = ka,
  ci_low = quantile(boot, 0.025, na.rm = TRUE), ci_high = quantile(boot, 0.975, na.rm = TRUE),
  ci_type = "percentile bootstrap, resampling products",
  n_boot = N_BOOT, n_boot_failed = sum(is.na(boot)), seed = SEED,
  n_units = ncol(rel_data), n_pairable_units = sum(colSums(!is.na(rel_data)) >= 2), n_raters = nrow(rel_data),
  package = paste0("irr ", packageVersion("irr")),
  interpretation = "Agreement (consensus) of single ratings; raters treated as interchangeable.")
write_csv(krippendorff, file.path(out, "krippendorff_alpha.csv"), na = "NA")
print(as.data.frame(krippendorff))
