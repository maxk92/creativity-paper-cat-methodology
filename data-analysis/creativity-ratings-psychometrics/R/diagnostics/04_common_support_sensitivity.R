# ============================================================
# Diagnostic sensitivity 04: the four models on the raters who used all seven categories (common category support)
# Promoted on 2026-12-08 from the verification script
# tests/verification_2026-12-08/04_common_support_sensitivity.R (procedure unchanged; the exports were added).
# Run through R/04_diagnostics.R (bash run_diagnostics.sh), which sets the paths, the
# replication counts and writes results/logs/diagnostic_manifest.csv.
# Reads results/data/ratings_wide.csv; writes to results/supplement/:
#   common_support_model_fit.csv, common_support_lr_tests.csv, common_support_m1_software.csv
# ============================================================
if (!exists("DIRS")) source("R/jrt_functions.R")
suppressPackageStartupMessages(library(sirt))
wide_df <- read_csv(file.path(DIRS$data, "ratings_wide.csv"), show_col_types = FALSE, col_types = cols(product_id = "c", .default = "i"))
wide <- as.matrix(wide_df[, -1]); rownames(wide) <- wide_df$product_id
full <- colnames(wide)[apply(wide, 2, function(x) length(unique(na.omit(x))) == 7)]
w <- wide[, full]; w <- w[rowSums(!is.na(w)) > 0, ]
cat("common-support subset:", ncol(w), "raters,", nrow(w), "products,", sum(!is.na(w)), "ratings\n")
long <- as.data.frame(as.table(w)) ; names(long) <- c("pid", "rater", "x"); long <- long[!is.na(long$x), ]
long$pid <- as.character(long$pid); long$rater <- as.character(long$rater); long <- long[order(long$pid, long$rater), ]
m1s <- sirt::rm.facets(dat = data.frame(creativity = long$x), pid = long$pid, rater = long$rater, theta.k = seq(-8, 8, length.out = 321),
                       est.b.rater = TRUE, est.a.item = FALSE, est.a.rater = FALSE, rater_item_int = FALSE, est.mean = FALSE, b.rater.center = 2)
m1m <- tryCatch(fit_mirt(w, "rsm", SE = FALSE), error = function(e) e)
m2 <- fit_mirt(w, "Rasch", SE = FALSE); m3 <- fit_mirt(w, "gpcm", SE = FALSE); g <- fit_mirt(w, "graded", SE = FALSE)
Jc <- ncol(w); Nc <- nrow(w)
ll1 <- as.numeric(logLik(m1s)); np1 <- (Jc - 1) + 6 + 1
cat(sprintf("M1 sirt: logLik %.4f (ic$np %d, true %d, iter %d)\n", ll1, m1s$ic$np, np1, m1s$iter))
if (!inherits(m1m, "error")) cat(sprintf("M1 mirt rsm: logLik %.4f nest %d converged %s | diff to sirt %.4f\n", extract.mirt(m1m, "logLik"), extract.mirt(m1m, "nest"), extract.mirt(m1m, "converged"), extract.mirt(m1m, "logLik") - ll1)) else cat("mirt rsm failed:", conditionMessage(m1m), "\n")
tab <- data.frame(model = c("M1", "M2", "M3", "GRM"), logLik = c(ll1, sapply(list(m2, m3, g), extract.mirt, "logLik")), npar = c(np1, sapply(list(m2, m3, g), extract.mirt, "nest")))
tab$AIC <- -2 * tab$logLik + 2 * tab$npar; tab$BIC <- -2 * tab$logLik + tab$npar * log(Nc); print(tab, digits = 9)
lr <- function(a, b) { x2 <- 2 * (tab$logLik[b] - tab$logLik[a]); df <- tab$npar[b] - tab$npar[a]; cat(sprintf("%s vs %s: X2 %.2f df %d p %.3g\n", tab$model[a], tab$model[b], x2, df, pchisq(x2, df, lower.tail = FALSE)))
  data.frame(comparison = paste(tab$model[a], "vs", tab$model[b]), logLik_restricted = tab$logLik[a], logLik_general = tab$logLik[b], X2 = x2, df = df, p = pchisq(x2, df, lower.tail = FALSE)) }
lr_tab <- rbind(lr(1, 2), lr(2, 3))
# --- exports (added 2026-12-08) ---
tab$software <- c("sirt::rm.facets", "mirt", "mirt", "mirt")
tab$n_raters <- Jc; tab$n_products <- Nc; tab$n_ratings <- sum(!is.na(w))
save_csv(tab[, c("model", "software", "logLik", "npar", "AIC", "BIC", "n_raters", "n_products", "n_ratings")], "common_support_model_fit", "supplement")
save_csv(lr_tab, "common_support_lr_tests", "supplement")
m1_sw <- data.frame(model = "M1", software = "sirt::rm.facets", logLik = ll1, npar = np1, iterations = m1s$iter, converged = NA)
if (!inherits(m1m, "error")) m1_sw <- rbind(m1_sw, data.frame(model = "M1", software = "mirt (rsm)", logLik = extract.mirt(m1m, "logLik"),
  npar = extract.mirt(m1m, "nest"), iterations = extract.mirt(m1m, "iterations"), converged = extract.mirt(m1m, "converged")))
m1_sw$logLik_minus_sirt <- m1_sw$logLik - ll1
save_csv(m1_sw, "common_support_m1_software", "supplement")
