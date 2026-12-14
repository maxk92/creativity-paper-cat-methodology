# ============================================================
# Diagnostic sensitivity 06: infit, outfit and Q3 of the observed data against data simulated from the fitted GRM on the realised design
# Promoted on 2026-12-08 from the verification script
# tests/verification_2026-12-08/06_model_adequacy_reference.R (procedure unchanged; the exports were added).
# Run through R/04_diagnostics.R (bash run_diagnostics.sh), which sets the paths, the
# replication counts and writes results/logs/diagnostic_manifest.csv.
# Reads results/data/ratings_wide.csv, results/models/grm.rds and results/supplement/{rater_fit,q3}.csv; writes to results/supplement/:
#   fit_model_reference_summary.csv, fit_model_reference_by_rater.csv, fit_model_reference_replicates.csv
# ============================================================
if (!exists("DIRS")) source("R/jrt_functions.R")
wide_df <- read_csv(file.path(DIRS$data, "ratings_wide.csv"), show_col_types = FALSE, col_types = cols(product_id = "c", .default = "i"))
wide <- as.matrix(wide_df[, -1]); rownames(wide) <- wide_df$product_id; storage.mode(wide) <- "integer"
mod <- readRDS(file.path(DIRS$models, "grm.rds")); raters <- colnames(wide); J <- ncol(wide); N <- nrow(wide); rated <- !is.na(wide)
mins <- extract.mirt(mod, "mins"); K <- extract.mirt(mod, "K")
fs <- eap_scores(mod); theta_eap <- fs[, "F1", drop = FALSE]
old <- read_csv(file.path(DIRS$supplement, "rater_fit.csv"), show_col_types = FALSE)
fit_infit <- itemfit(mod, fit_stats = "infit", Theta = theta_eap, method = "EAP")
cat("infit/outfit reproduce saved CSV: max abs diff", max(abs(fit_infit$infit - old$infit), abs(fit_infit$outfit - old$outfit)), "\n")
# manual infit/outfit on internal codes 0..K-1
ms <- function(dat_int, th) { t(vapply(seq_len(J), function(j) { o <- !is.na(dat_int[, j]); P <- probtrace(extract.item(mod, j), matrix(th[o])); k <- 0:(K[j] - 1)
  E <- as.vector(P %*% k); W <- as.vector(P %*% k^2) - E^2; r2 <- (dat_int[o, j] - E)^2; c(outfit = mean(r2 / W), infit = sum(r2) / sum(W)) }, numeric(2))) }
obs_int <- sweep(extract.mirt(mod, "data"), 2, mins)
m0 <- ms(obs_int, fs[, "F1"])
cat("manual vs itemfit: max abs diff infit", max(abs(m0[, "infit"] - fit_infit$infit)), " outfit", max(abs(m0[, "outfit"] - fit_infit$outfit)), "\n")
cat("observed infit range", round(range(m0[, "infit"]), 3), " outfit range", round(range(m0[, "outfit"]), 3), " flagged outside [.7,1.3]:", sum(m0[, "infit"] < .7 | m0[, "infit"] > 1.3 | m0[, "outfit"] < .7 | m0[, "outfit"] > 1.3), "\n")
# Q3 as in the pipeline, and with consistently coded residuals
q3_of <- function(dat_int, th) { res <- vapply(seq_len(J), function(j) dat_int[, j] - expected.item(extract.item(mod, j), matrix(th)), numeric(N))
  pr <- t(combn(J, 2)); q <- apply(pr, 1, function(p) { both <- !is.na(dat_int[, p[1]]) & !is.na(dat_int[, p[2]]); n <- sum(both)
    if (n >= 3 && sd(res[both, p[1]]) > 0 && sd(res[both, p[2]]) > 0) cor(res[both, p[1]], res[both, p[2]]) else NA_real_ })
  nc <- apply(pr, 1, function(p) sum(rated[, p[1]] & rated[, p[2]])); list(q = q, n = nc) }
qo <- q3_of(obs_int, fs[, "F1"]); oldq <- read_csv(file.path(DIRS$supplement, "q3.csv"), show_col_types = FALSE)
cat("Q3 reproduce saved CSV (consistent 0-based coding): max abs diff", max(abs(qo$q - oldq$q3), na.rm = TRUE), " computable", sum(!is.na(qo$q)), " mean", round(mean(qo$q, na.rm = TRUE), 4),
    " flagged", sum(!is.na(qo$q) & qo$n >= 30 & abs(qo$q - mean(qo$q, na.rm = TRUE)) > .2), " pairs n>=30:", sum(qo$n >= 30), "\n")
# S-X2 reproducibility with the same seed
sv_fixed <- mod2values(mod); sv_fixed$est <- FALSE
set.seed(SEED)
sx <- bind_rows(lapply(seq_len(20), function(m) { pv <- fscores(mod, method = "EAP", plausible.draws = 1, verbose = FALSE); dat_m <- suppressWarnings(imputeMissing(mod, pv))
  mod_m <- suppressMessages(mirt(dat_m, 1, itemtype = "graded", pars = sv_fixed, TOL = NaN, quadpts = MIRT_QUADPTS, verbose = FALSE)); f <- itemfit(mod_m, fit_stats = "S_X2")
  data.frame(imputation = m, rater_id = f$item, S_X2 = f$S_X2, df = f$df.S_X2) })) %>% group_by(rater_id) %>% summarise(S_X2 = mean(S_X2), df = mean(df), .groups = "drop")
sx <- sx[match(old$rater_id, sx$rater_id), ]
cat("S-X2 reproduce saved CSV with same seed: max abs diff", max(abs(sx$S_X2 - old$S_X2)), " | saved p<.05:", sum(old$p_S_X2 < .05), "of 40; min p", signif(min(old$p_S_X2), 3), "\n")
# parametric reference: data simulated from the fitted GRM on the ACTUAL design, scored with fixed parameters
NREP <- if (exists("DIAG_N_REPS")) DIAG_N_REPS else 100L; set.seed(SEED)
ref <- lapply(seq_len(NREP), function(r) { th <- rnorm(N); sim <- simdata(model = mod, Theta = matrix(th)); sim[!rated] <- NA
  f <- fscores(mod, response.pattern = sim, method = "EAP", append_response.pattern = FALSE, verbose = FALSE)[, "F1"]
  si <- sweep(sim, 2, mins); m <- ms(si, f); q <- q3_of(si, f)
  list(infit = m[, "infit"], outfit = m[, "outfit"], q3_mean = mean(q$q, na.rm = TRUE), q3_flag = sum(!is.na(q$q) & q$n >= 30 & abs(q$q - mean(q$q, na.rm = TRUE)) > .2),
       n_flag = sum(m[, "infit"] < .7 | m[, "infit"] > 1.3 | m[, "outfit"] < .7 | m[, "outfit"] > 1.3)) })
inf <- do.call(rbind, lapply(ref, `[[`, "infit")); out <- do.call(rbind, lapply(ref, `[[`, "outfit"))
g <- function(n) vapply(ref, `[[`, numeric(1), n)
cat(sprintf("\nUNDER THE FITTED MODEL (%d simulated data sets, actual design):\n", NREP))
cat(sprintf("  infit: mean over raters and reps %.3f (rater means range %.3f-%.3f); outfit mean %.3f (%.3f-%.3f)\n", mean(inf), min(colMeans(inf)), max(colMeans(inf)), mean(out), min(colMeans(out)), max(colMeans(out))))
cat(sprintf("  raters flagged outside [.7,1.3] per data set: mean %.1f, 95%% range %g-%g (observed: %d)\n", mean(g("n_flag")), quantile(g("n_flag"), .025), quantile(g("n_flag"), .975), sum(m0[, "infit"] < .7 | m0[, "infit"] > 1.3 | m0[, "outfit"] < .7 | m0[, "outfit"] > 1.3)))
cat(sprintf("  mean Q3: mean %.3f, 95%% range %.3f to %.3f (observed %.3f)\n", mean(g("q3_mean")), quantile(g("q3_mean"), .025), quantile(g("q3_mean"), .975), mean(qo$q, na.rm = TRUE)))
cat(sprintf("  Q3 pairs flagged: mean %.1f, 95%% range %g-%g (observed %d)\n", mean(g("q3_flag")), quantile(g("q3_flag"), .025), quantile(g("q3_flag"), .975), sum(!is.na(qo$q) & qo$n >= 30 & abs(qo$q - mean(qo$q, na.rm = TRUE)) > .2)))
# per-rater: observed infit/outfit vs model reference interval
lo_i <- apply(inf, 2, quantile, .025); hi_i <- apply(inf, 2, quantile, .975); lo_o <- apply(out, 2, quantile, .025); hi_o <- apply(out, 2, quantile, .975)
pr <- data.frame(rater_id = raters, n = colSums(rated), infit = m0[, "infit"], infit_ref_mean = colMeans(inf), infit_ref_lo = lo_i, infit_ref_hi = hi_i,
                 outfit = m0[, "outfit"], outfit_ref_mean = colMeans(out), outfit_ref_lo = lo_o, outfit_ref_hi = hi_o)
pr$infit_outside <- pr$infit < pr$infit_ref_lo | pr$infit > pr$infit_ref_hi; pr$outfit_outside <- pr$outfit < pr$outfit_ref_lo | pr$outfit > pr$outfit_ref_hi
cat(sprintf("  raters whose observed infit lies outside the model 95%% reference range: %d (below %d, above %d); outfit: %d (below %d, above %d)\n",
            sum(pr$infit_outside), sum(pr$infit < pr$infit_ref_lo), sum(pr$infit > pr$infit_ref_hi), sum(pr$outfit_outside), sum(pr$outfit < pr$outfit_ref_lo), sum(pr$outfit > pr$outfit_ref_hi)))
print(pr[pr$infit_outside | pr$outfit_outside, ], row.names = FALSE, digits = 3)
# --- exports (added 2026-12-08) ---
flag_obs <- sum(m0[, "infit"] < .7 | m0[, "infit"] > 1.3 | m0[, "outfit"] < .7 | m0[, "outfit"] > 1.3)
q3_flag_obs <- sum(!is.na(qo$q) & qo$n >= 30 & abs(qo$q - mean(qo$q, na.rm = TRUE)) > .2)
srow <- function(d, obs, x) data.frame(diagnostic = d, observed = obs, simulated_mean = mean(x), simulated_q025 = unname(quantile(x, .025)), simulated_q975 = unname(quantile(x, .975)))
ref_sum <- rbind(srow("raters_flagged_infit_or_outfit", flag_obs, g("n_flag")), srow("mean_q3", mean(qo$q, na.rm = TRUE), g("q3_mean")), srow("q3_pairs_flagged", q3_flag_obs, g("q3_flag")))
ref_sum$n_reps <- NREP; ref_sum$n_q3_pairs_computable <- sum(!is.na(qo$q)); ref_sum$n_q3_pairs_overlap_30 <- sum(qo$n >= 30)
ref_sum$n_raters_infit_outside_reference <- sum(pr$infit_outside); ref_sum$n_raters_outfit_outside_reference <- sum(pr$outfit_outside)
save_csv(ref_sum, "fit_model_reference_summary", "supplement")
names(pr)[names(pr) == "n"] <- "n_ratings"
save_csv(pr, "fit_model_reference_by_rater", "supplement")
colnames(inf) <- paste0("infit_", raters); colnames(out) <- paste0("outfit_", raters)
save_csv(cbind(data.frame(replicate = seq_len(NREP), n_raters_flagged = g("n_flag"), q3_mean = g("q3_mean"), q3_pairs_flagged = g("q3_flag")), inf, out), "fit_model_reference_replicates", "supplement")
