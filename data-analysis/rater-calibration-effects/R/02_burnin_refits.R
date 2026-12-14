# ============================================================
# 02 Burn-in refits (step 2).
#
# For each burn-in length k the GRM is refitted without each rater's first k
# ratings ("first"). Dropping ANY k ratings per rater lowers reliability and
# widens standard errors, so every such fit has a matched control: the same
# raters, with k randomly chosen ratings dropped per rater instead ("random",
# N_CONTROL replicates). Only the difference first - random speaks about calibration.
#
# Raters left with fewer than 15 ratings (or one category) are excluded, as the
# paper's rule would do; the control uses the same raters.
#
# The dropped ratings are then predicted out of sample from the refitted model
# (rater parameters and product scores from the remaining data): are a rater's
# first k ratings predicted worse than k random ratings of the same rater?
#
# Outputs (results/): burnin_fits.csv (one row per fit), burnin_raters.csv
# (fit x rater), burnin_summary.csv (first vs random per k).
# CALIB_INPUT_POS / CALIB_TAG / CALIB_K / CALIB_NCONTROL let 03_method_check.R reuse this script.
# ============================================================
source(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])), "calib_functions.R"))
suppressPackageStartupMessages(library(parallel))

TAG <- Sys.getenv("CALIB_TAG", "")
out_name <- function(x) paste0(x, TAG)
N_CONTROL <- as.integer(Sys.getenv("CALIB_NCONTROL", if (QUICK) "2" else "100"))
# Same estimation settings as the paper, except the cap on EM cycles: subsets with
# sparsely rated raters can need more than the pipeline's 2000 cycles to reach the
# same tolerance. The full-data fit converges well below the cap either way.
REFIT_NCYCLES <- 5000L
fit_refit <- function(wide) {
  set.seed(SEED)
  mirt(wide, model = 1, itemtype = "graded", method = MIRT_METHOD, quadpts = MIRT_QUADPTS,
       SE = TRUE, SE.type = MIRT_SE_TYPE, TOL = MIRT_TOL,
       technical = list(NCYCLES = REFIT_NCYCLES), verbose = FALSE)
}
k_grid <- if (nzchar(Sys.getenv("CALIB_K"))) as.integer(strsplit(Sys.getenv("CALIB_K"), ",")[[1]]) else K_GRID
if (QUICK && !nzchar(Sys.getenv("CALIB_K"))) k_grid <- c(10L, 50L)

pos_file <- Sys.getenv("CALIB_INPUT_POS", file.path(OUT_DATA, "rating_positions.csv"))
pos <- read_csv(pos_file, show_col_types = FALSE, col_types = cols(product_id = "c", rater_id = "c", .default = "?"))
full <- apply_rater_rule(pos)

# --- one fit ---------------------------------------------------------------------
# `train`: ratings kept; `held`: ratings dropped from raters that stay in the model.
one_fit <- function(train, held, type, k, rep, ref_scores = NULL) {
  wide <- to_wide(train)
  t0 <- Sys.time()
  mod <- suppressMessages(fit_refit(wide))
  secs <- as.numeric(difftime(Sys.time(), t0, units = "secs"))
  fs <- eap_scores(mod)
  rt <- suppressWarnings(rater_table(mod, train))
  oos_r <- NULL
  row <- data.frame(type = type, k = k, rep = rep,
                    n_ratings = nrow(train), n_raters = ncol(wide), n_products = nrow(wide),
                    n_products_single_rating = sum(rowSums(!is.na(wide)) == 1),
                    converged = extract.mirt(mod, "converged"), iterations = extract.mirt(mod, "iterations"),
                    fit_seconds = secs, logLik = extract.mirt(mod, "logLik"),
                    empirical_reliability = empirical_rel(fs),
                    model_based_reliability = tryCatch(marginal_rxx(mod), error = function(e) NA_real_),
                    mean_psd = mean(fs[, "SE_F1"]),
                    n_raters_fewer_categories = sum(rt$n_categories_used < K_CATEGORIES))
  scores <- data.frame(product_id = rownames(wide), theta = fs[, "F1"], psd = fs[, "SE_F1"])
  if (!is.null(ref_scores)) {
    m <- inner_join(scores, ref_scores, by = "product_id", suffix = c("", "_ref"))
    row$n_products_common <- nrow(m)
    row$score_pearson <- cor(m$theta, m$theta_ref)
    row$score_spearman <- cor(m$theta, m$theta_ref, method = "spearman")
    row$score_mean_abs_diff <- mean(abs(m$theta - m$theta_ref))
  }
  # out-of-sample prediction of the dropped ratings
  if (nrow(held)) {
    pr <- predict_ratings(mod, wide, held) %>% filter(n_other >= 1)
    ok <- pr$p_obs > 0  # category the rater never used in the training data
    ec <- pr$expected - ave(pr$expected, pr$rater_id)
    row$oos_n <- nrow(pr)
    row$oos_n_unseen_category <- sum(!ok)
    row$oos_mean_loglik <- mean(log(pr$p_obs[ok]))
    row$oos_noise <- mean(pr$z^2)
    row$oos_shift <- mean(pr$resid)
    row$oos_compression <- sum((pr$resid - ave(pr$resid, pr$rater_id)) * ec) / sum(ec^2)
    row$oos_mean_abs_resid <- mean(abs(pr$resid))
    oos_r <- pr %>% mutate(ok = ok, ec = ec) %>% group_by(rater_id) %>%
      summarise(oos_n = n(), oos_n_unseen_category = sum(!ok), oos_sum_loglik = sum(log(p_obs[ok])),
                oos_sum_z2 = sum(z^2), oos_sum_resid = sum(resid), oos_sum_abs_resid = sum(abs(resid)),
                oos_sxy = sum((resid - mean(resid)) * ec), oos_sxx = sum(ec^2), .groups = "drop")
    rt <- left_join(rt, oos_r, by = "rater_id")
  }
  list(fit = row, raters = cbind(type = type, k = k, rep = rep, rt), scores = scores)
}

# --- the full-data fit (k = 0) ------------------------------------------------------
message(sprintf("02 burn-in: full data %d ratings, %d raters; k = %s; %d control replicates; %d cores",
                nrow(full), n_distinct(full$rater_id), paste(k_grid, collapse = ","), N_CONTROL, N_CORES))
base <- one_fit(full, full[0, ], "full", 0L, 0L)
ref_scores <- base$scores
message(sprintf("  k = 0: empirical reliability %.6f, %d EM cycles, %.0f s",
                base$fit$empirical_reliability, base$fit$iterations, base$fit$fit_seconds))

# --- jobs ---------------------------------------------------------------------------
jobs <- bind_rows(lapply(k_grid, function(k) data.frame(k = k, type = c("first", rep("random", N_CONTROL)),
                                                         rep = c(0L, seq_len(N_CONTROL)))))
run_job <- function(i) {
  k <- jobs$k[i]; type <- jobs$type[i]; rep <- jobs$rep[i]
  # raters that keep at least 15 ratings in at least 2 categories once their first k are gone
  stay <- unique(apply_rater_rule(full %>% filter(rating_order > k))$rater_id)
  d <- full %>% filter(rater_id %in% stay)
  if (type == "first") {
    drop <- d$rating_order <= k
  } else {
    set.seed(SEED + 1000L * k + rep)
    drop <- logical(nrow(d))
    # as many random ratings per rater as the "first" fit drops for that rater (= k for
    # positions in the whole sequence; more for positions within sessions, 04_session_effects.R)
    for (r in stay) {
      i_r <- which(d$rater_id == r)
      drop[i_r[sample.int(length(i_r), sum(d$rating_order[i_r] <= k))]] <- TRUE
    }
  }
  train <- d[!drop, ]
  if (n_distinct(apply_rater_rule(train)$rater_id) < length(stay))
    return(list(error = sprintf("k=%d %s rep %d: a rater fell below the rule after the random drop", k, type, rep)))
  tryCatch(one_fit(train, d[drop, ], type, k, rep, ref_scores),
           error = function(e) list(error = sprintf("k=%d %s rep %d: %s", k, type, rep, conditionMessage(e))))
}
res <- mclapply(seq_len(nrow(jobs)), run_job, mc.cores = N_CORES, mc.preschedule = FALSE)
errs <- Filter(function(x) !is.null(x$error) || inherits(x, "try-error"), res)
for (e in errs) message("  FAILED: ", if (is.list(e)) e$error else as.character(e))
res <- Filter(function(x) is.list(x) && is.null(x$error), res)

fits <- bind_rows(c(list(base$fit), lapply(res, `[[`, "fit")))
raters <- bind_rows(c(list(base$raters), lapply(res, `[[`, "raters")))
write_out(fits, out_name("burnin_fits"))
write_out(raters, out_name("burnin_raters"))

# --- rater parameters relative to the full-data fit, on the raters present at every k ---
common <- Reduce(intersect, split(raters$rater_id, list(raters$type, raters$k, raters$rep), drop = TRUE))
base_r <- base$raters %>% select(rater_id, a0 = a, a_se0 = a_se, info0 = info_per_rating)
rater_summary <- raters %>% filter(type != "full", rater_id %in% common) %>%
  left_join(base_r, by = "rater_id") %>%
  group_by(type, k, rep) %>%
  summarise(n_raters_common = n(),
            mean_log_a_ratio = mean(log(a / a0)), median_a = median(a),
            median_a_se = median(a_se, na.rm = TRUE), median_rel_se_a = median(a_se / a, na.rm = TRUE),
            mean_info_per_rating = mean(info_per_rating), median_infit = median(infit, na.rm = TRUE),
            median_outfit = median(outfit, na.rm = TRUE), mean_b_range = mean(b_range),
            # held-out ratings of these raters only (they keep >= 15 ratings at every k)
            common_oos_n = sum(oos_n, na.rm = TRUE),
            common_oos_noise = sum(oos_sum_z2, na.rm = TRUE) / sum(oos_n, na.rm = TRUE),
            common_oos_mean_loglik = sum(oos_sum_loglik, na.rm = TRUE) / sum(oos_n - oos_n_unseen_category, na.rm = TRUE),
            common_oos_shift = sum(oos_sum_resid, na.rm = TRUE) / sum(oos_n, na.rm = TRUE),
            common_oos_mean_abs_resid = sum(oos_sum_abs_resid, na.rm = TRUE) / sum(oos_n, na.rm = TRUE),
            common_oos_compression = sum(oos_sxy, na.rm = TRUE) / sum(oos_sxx, na.rm = TRUE), .groups = "drop")

# --- first versus random, per k -------------------------------------------------------
metrics <- c("empirical_reliability", "model_based_reliability", "mean_psd", "score_pearson", "score_spearman",
             "score_mean_abs_diff", "oos_mean_loglik", "oos_noise", "oos_shift", "oos_compression",
             "oos_mean_abs_resid", "mean_log_a_ratio", "median_a", "median_rel_se_a", "mean_info_per_rating",
             "median_infit", "median_outfit", "mean_b_range",
             "common_oos_noise", "common_oos_mean_loglik", "common_oos_shift", "common_oos_mean_abs_resid",
             "common_oos_compression")
all_m <- fits %>% filter(type != "full") %>% left_join(rater_summary, by = c("type", "k", "rep"))
summary_tab <- bind_rows(lapply(k_grid, function(kk) bind_rows(lapply(intersect(metrics, names(all_m)), function(m) {
  f <- all_m[[m]][all_m$k == kk & all_m$type == "first"]
  r <- all_m[[m]][all_m$k == kk & all_m$type == "random"]
  r <- r[is.finite(r)]  # e.g. no standard errors in a fit that stopped at the cycle limit
  if (!length(f) || !length(r)) return(NULL)
  data.frame(k = kk, metric = m, first = f, random_mean = mean(r), random_sd = sd(r),
             random_min = min(r), random_max = max(r), n_random = length(r),
             difference = f - mean(r), z_vs_random = (f - mean(r)) / sd(r),
             outside_random_range = f < min(r) | f > max(r),
             # two-sided rank p-value of the first-k fit among the random-k fits
             p_rank = min(1, 2 * min(sum(r <= f) + 1, sum(r >= f) + 1) / (length(r) + 1)))
}))))
info <- fits %>% filter(type == "first") %>%
  transmute(k, n_raters, n_ratings, n_products, n_products_single_rating,
            ratings_removed = base$fit$n_ratings - n_ratings, products_lost = base$fit$n_products - n_products)
write_out(left_join(summary_tab, info, by = "k"), out_name("burnin_summary"))
write_out(all_m, out_name("burnin_fits_with_rater_summaries"))
write_out(data.frame(rater_id = common), out_name("burnin_common_raters"))
message(sprintf("02 burn-in: %d fits, %d failed, all converged: %s; median fit time %.0f s",
                nrow(fits), length(errs), all(fits$converged), median(fits$fit_seconds)))
