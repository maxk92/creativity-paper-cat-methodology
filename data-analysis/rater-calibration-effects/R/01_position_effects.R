# ============================================================
# 01 Position effects under the current model (step 1).
#
# Every rating is compared with what the fitted GRM predicts for that rater from
# the OTHER raters' ratings of the same product (leave-one-rater-out), so the
# rating under test does not help to estimate the score it is judged against.
# Products rated by a single rater have no such prediction and are left out.
#
# Outputs (results/):
#   data/rating_residuals.csv        one row per rating (gitignored)
#   position_bins.csv                signatures by position bin, with bootstrap CIs
#   position_bins_vs_late.csv        within-rater difference of each bin from 101+
#   position_first_k.csv             first k vs later ratings, permutation test
#   position_model.csv               mixed-model tests of a position trend
#   position_by_rater.csv            first 20 vs later, per rater
# CALIB_INPUT_POS / CALIB_MODEL / CALIB_TAG let 03_method_check.R reuse this script.
# ============================================================
source(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])), "calib_functions.R"))
suppressPackageStartupMessages({ library(lme4); library(ordinal) })

TAG <- Sys.getenv("CALIB_TAG", "")
N_BOOT <- if (QUICK) 200L else 2000L
N_PERM <- if (QUICK) 200L else 5000L
out_name <- function(x) paste0(x, TAG)

pos_file <- Sys.getenv("CALIB_INPUT_POS", file.path(OUT_DATA, "rating_positions.csv"))
pos <- read_csv(pos_file, show_col_types = FALSE, col_types = cols(product_id = "c", rater_id = "c", .default = "?"))
long <- apply_rater_rule(pos)
wide <- to_wide(long)

model_file <- Sys.getenv("CALIB_MODEL", file.path(DIRS$models, "grm.rds"))
if (file.exists(model_file)) {
  mod <- readRDS(model_file)
  stopifnot(identical(dim(extract.mirt(mod, "data")), dim(wide)),
            identical(colnames(extract.mirt(mod, "data")), colnames(wide)))
} else {
  message("01 position: no fitted model at ", model_file, " - fitting the GRM")
  mod <- fit_mirt(wide, "graded")
}
message(sprintf("01 position: %d ratings, %d raters, %d products; empirical reliability %.4f",
                nrow(long), ncol(wide), nrow(wide), empirical_rel(eap_scores(mod))))

# --- leave-one-rater-out predictions ------------------------------------------------
pred <- predict_ratings(mod, wide, add_previous(long))
tab <- pred %>% filter(n_other >= 1) %>% add_signature_columns() %>%
  mutate(bin = pos_bin(rating_order))
write_out(tab %>% select(product_id, rater_id, rating, rating_order, trial_index, tied, bin, n_other,
                         theta_loo, psd_loo, expected, pred_var, resid, z, p_obs, ec, ext, prev_rating),
          out_name("rating_residuals"), OUT_DATA)
message(sprintf("  %d of %d ratings have a leave-one-rater-out prediction (product rated by >= 2 raters)",
                nrow(tab), nrow(pred)))

ambiguous <- unique(pos$rater_id[pos$tied])
samples <- list(all_raters = tab, ordered_raters = tab %>% filter(!rater_id %in% ambiguous))

boot_ci <- function(stat_fun, raters, n_boot = N_BOOT) {
  est <- stat_fun(raters)
  bs <- vapply(seq_len(n_boot), function(b) stat_fun(sample(raters, replace = TRUE)), numeric(length(est)))
  if (is.null(dim(bs))) bs <- matrix(bs, 1)
  data.frame(estimate = est, ci_low = apply(bs, 1, quantile, 0.025, na.rm = TRUE),
             ci_high = apply(bs, 1, quantile, 0.975, na.rm = TRUE))
}

# --- A. signatures by position bin ---------------------------------------------------
set.seed(SEED)
bins <- bind_rows(lapply(names(samples), function(s) {
  ss <- suff_stats(samples[[s]], rater_id, bin)
  by_rater <- split(ss, ss$rater_id)
  raters <- names(by_rater)
  bind_rows(lapply(POS_LABELS, function(b) {
    f <- function(r) pooled_stats(bind_rows(by_rater[r]) %>% filter(bin == b))
    ci <- boot_ci(f, raters)
    cur <- ss %>% filter(bin == b)
    data.frame(sample = s, bin = b, n_ratings = sum(cur$n), n_raters = nrow(cur), n_with_previous = sum(cur$n_prev),
               statistic = names(f(raters)), ci, row.names = NULL)
  }))
}))
write_out(bins, out_name("position_bins"))

# Each bin minus the reference bin (101+), only for raters with ratings in both.
set.seed(SEED)
bins_vs_late <- bind_rows(lapply(names(samples), function(s) {
  ss <- suff_stats(samples[[s]], rater_id, bin)
  have_ref <- unique(ss$rater_id[ss$bin == REF_BIN])
  by_rater <- split(ss %>% filter(rater_id %in% have_ref), ss$rater_id[ss$rater_id %in% have_ref])
  bind_rows(lapply(setdiff(POS_LABELS, REF_BIN), function(b) {
    f <- function(r) {
      d <- bind_rows(by_rater[r])
      (pooled_stats(d %>% filter(bin == b)) - pooled_stats(d %>% filter(bin == REF_BIN)))[SIGNATURES]
    }
    data.frame(sample = s, bin = b, n_raters = length(by_rater), statistic = SIGNATURES,
               boot_ci(f, names(by_rater)), row.names = NULL)
  }))
}))
write_out(bins_vs_late, out_name("position_bins_vs_late"))

# --- B. first k versus later ratings: within-rater permutation test -------------------
# Statistic: pooled within-rater deviation in the first k ratings minus that in the
# later ratings. Null distribution: positions permuted within each rater.
first_k_stats <- function(d, pos) {
  vapply(K_GRID, function(k) {
    e <- pos <= k
    early <- c(mean(d$z2_w[e]), mean(d$resid_w[e]), sum(d$comp_w[e] * d$ec[e]) / sum(d$ec[e]^2),
               mean(d$ext_w[e]), mean(d$top_w[e]),
               sum(d$con_w[e] * d$prev_c[e], na.rm = TRUE) / sum(d$prev_c[e]^2, na.rm = TRUE))
    late <- c(mean(d$z2_w[!e]), mean(d$resid_w[!e]), sum(d$comp_w[!e] * d$ec[!e]) / sum(d$ec[!e]^2),
              mean(d$ext_w[!e]), mean(d$top_w[!e]),
              sum(d$con_w[!e] * d$prev_c[!e], na.rm = TRUE) / sum(d$prev_c[!e]^2, na.rm = TRUE))
    early - late
  }, numeric(length(SIGNATURES)))
}
set.seed(SEED)
first_k <- bind_rows(lapply(names(samples), function(s) {
  d <- samples[[s]]
  obs <- first_k_stats(d, d$rating_order)
  idx <- split(seq_len(nrow(d)), d$rater_id)
  perm <- replicate(N_PERM, {
    p <- d$rating_order
    for (i in idx) p[i] <- p[i][sample.int(length(i))]
    first_k_stats(d, p)
  })
  sdp <- apply(perm, c(1, 2), sd)
  p_single <- (apply(abs(perm) >= as.vector(abs(obs)), c(1, 2), sum) + 1) / (N_PERM + 1)
  # family-wise over the k grid: largest |statistic / sd| over k, per signature
  max_perm <- apply(sweep(abs(perm), c(1, 2), sdp, "/"), c(1, 3), max)
  p_max <- vapply(seq_along(SIGNATURES), function(i)
    (sum(max_perm[i, ] >= max(abs(obs[i, ]) / sdp[i, ])) + 1) / (N_PERM + 1), numeric(1))
  bind_rows(lapply(seq_along(K_GRID), function(j) {
    data.frame(sample = s, k = K_GRID[j], n_first = sum(d$rating_order <= K_GRID[j]),
               n_later = sum(d$rating_order > K_GRID[j]), statistic = SIGNATURES,
               difference = obs[, j], null_sd = sdp[, j],
               null_q025 = apply(perm[, j, ], 1, quantile, 0.025), null_q975 = apply(perm[, j, ], 1, quantile, 0.975),
               p = p_single[, j], p_adjusted_over_k = p_max, n_permutations = N_PERM)
  }))
}))
write_out(first_k, out_name("position_first_k"))

# --- C. mixed models for a position trend -----------------------------------------------
# lpos = log2(position), centred: effects are per doubling of the position.
model_rows <- bind_rows(lapply(names(samples), function(s) {
  d <- samples[[s]] %>% mutate(lpos = log2(rating_order) - mean(log2(rating_order)),
                               theta_c = theta_loo - mean(theta_loo),
                               rating_f = factor(rating, levels = SCALE_MIN:SCALE_MAX, ordered = TRUE))
  grab <- function(coefs, term, model, meaning) {
    data.frame(sample = s, model = model, term = term, meaning = meaning,
               estimate = coefs[term, 1], se = coefs[term, 2],
               ci_low = coefs[term, 1] - 1.96 * coefs[term, 2], ci_high = coefs[term, 1] + 1.96 * coefs[term, 2],
               p = 2 * pnorm(-abs(coefs[term, 1] / coefs[term, 2])))
  }
  out <- list()
  m_clmm <- tryCatch(clmm(rating_f ~ theta_c * lpos + (1 + theta_c | rater_id), data = d, Hess = TRUE),
                     error = function(e) { message("  clmm failed: ", conditionMessage(e)); NULL })
  if (!is.null(m_clmm)) {
    cf <- coef(summary(m_clmm))
    out$a <- grab(cf, "theta_c:lpos", "ordinal mixed model: rating ~ score x position",
                  "discrimination: change of the slope on the leave-one-out score per doubling of position (calibration predicts > 0)")
    out$b <- grab(cf, "lpos", "ordinal mixed model: rating ~ score x position",
                  "severity: shift of the rating (logit) per doubling of position")
  }
  m_comp <- lmer(resid ~ ec * lpos + (1 + ec | rater_id), data = d)
  out$c <- grab(coef(summary(m_comp)), "ec:lpos", "linear mixed model: residual ~ expected x position",
                "compression: change of the residual slope per doubling of position (calibration predicts > 0)")
  out$d <- grab(coef(summary(m_comp)), "lpos", "linear mixed model: residual ~ expected x position",
                "severity: shift of the residual (scale points) per doubling of position")
  m_noise <- lmer(z2 ~ lpos + (1 | rater_id), data = d)
  out$e <- grab(coef(summary(m_noise)), "lpos", "linear mixed model: squared standardised residual ~ position",
                "noise: change of the squared standardised residual per doubling of position (calibration predicts < 0)")
  m_ext <- lmer(ext ~ lpos + (1 | rater_id), data = d)
  out$f <- grab(coef(summary(m_ext)), "lpos", "linear mixed model: extremity ~ position",
                "extremity: change of |rating - rater median| beyond expectation per doubling of position (calibration predicts > 0)")
  bind_rows(out)
}))
write_out(model_rows, out_name("position_model"))

# --- D. per rater: first 20 versus later ---------------------------------------------------
by_rater <- tab %>% mutate(part = ifelse(rating_order <= 20, "first20", "later")) %>%
  group_by(rater_id, part) %>%
  summarise(n = n(), noise = mean(z2), shift = mean(resid),
            compression = sum(resid * ec) / sum(ec^2), extremity = mean(ext), .groups = "drop") %>%
  pivot_wider(names_from = part, values_from = c(n, noise, shift, compression, extremity)) %>%
  mutate(order_ambiguous = rater_id %in% ambiguous) %>%
  arrange(factor(rater_id, levels = rater_order(rater_id)))
write_out(by_rater, out_name("position_by_rater"))
message("01 position: done")
