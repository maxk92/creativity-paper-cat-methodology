# ============================================================
# 04 Session starts: do raters recalibrate at the start of each rating session?
#
# The calibration literature treats the series (a game, an exam day) as the unit.
# Here a new session starts when more than SESSION_GAP_MIN minutes lie between two
# consecutive ratings of a rater. Ratings from batch uploads (tied timestamps) are
# removed first: their time of rating is unknown. Offline ratings are kept: their
# files were written one per action at the time of the rating.
#
# Step 1 as in 01_position_effects.R, with the position within the session in
# place of the position in the whole sequence. Predictions come from the paper's
# GRM (fitted to all ratings). Samples:
#   all_sessions      all remaining ratings
#   later_sessions    without each rater's first session (session start without career start)
#   unbatched_raters  without the raters that have batch uploads
# Step 2: 02_burnin_refits.R on the data without batch ratings, dropping the first
# k ratings of EVERY session against the same number of random ratings per rater.
#
# Outputs (results/): session_summary.csv, session_bins.csv, session_bins_vs_late.csv,
# session_first_k.csv, session_model.csv, burnin_*_session.csv;
# data/rating_positions_session.csv (gitignored)
# ============================================================
source(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])), "calib_functions.R"))
suppressPackageStartupMessages({ library(lme4); library(ordinal) })

SESSION_GAP_MIN <- 60
K_SESS <- c(3L, 5L, 10L, 15L, 20L, 30L)        # first k ratings of a session
K_REFIT <- "5,10,20"
S_BREAKS <- c(0, 3, 5, 10, 20, 30, 50, Inf)
S_LABELS <- c("1-3", "4-5", "6-10", "11-20", "21-30", "31-50", "51+")
S_REF <- "51+"
N_BOOT <- if (QUICK) 200L else 2000L
N_PERM <- if (QUICK) 200L else 5000L

# --- sessions -------------------------------------------------------------------------
pos <- read_positions()
batch_raters <- unique(pos$rater_id[pos$tied])
sess <- pos %>% filter(!tied) %>% arrange(rater_id, timestamp, product_id) %>%
  group_by(rater_id) %>%
  mutate(gap_min = as.numeric(difftime(timestamp, lag(timestamp), units = "mins")),
         session_index = cumsum(is.na(gap_min) | gap_min > SESSION_GAP_MIN)) %>%
  group_by(rater_id, session_index) %>%
  mutate(session_pos = row_number(), session_len = n()) %>%
  group_by(rater_id) %>%
  # previous rating: same session, at most MAX_GAP_MIN minutes earlier
  mutate(prev_rating = ifelse(session_pos > 1 & gap_min <= MAX_GAP_MIN, lag(rating), NA_integer_)) %>%
  ungroup()

# position file for 02_burnin_refits.R: "rating_order" is the position within the session
f_sess <- write_out(sess %>% transmute(product_id, rater_id, rating, timestamp, rating_order = session_pos,
                                       rating_order_overall = rating_order, session_index, session_len, offline),
                    "rating_positions_session", OUT_DATA)

modelled <- apply_rater_rule(sess)
per_session <- modelled %>% distinct(rater_id, session_index, session_len)
per_rater <- per_session %>% count(rater_id, name = "n_sessions")
q <- function(x) sprintf("%s, %s, %s", format(min(x)), format(median(x)), format(max(x)))
write_out(data.frame(
  quantity = c("Session gap (minutes)", "Batch ratings removed (tied timestamps)", "Ratings left",
               "Raters with at least 15 ratings left", "Ratings of these raters", "Sessions of these raters",
               "Sessions per rater: minimum, median, maximum", "Ratings per session: minimum, median, maximum",
               "Raters with more than one session", "Ratings in a rater's first session",
               "Ratings in later sessions", "Share of offline ratings"),
  value = c(SESSION_GAP_MIN, sum(pos$tied), nrow(sess), n_distinct(modelled$rater_id), nrow(modelled),
            nrow(per_session), q(per_rater$n_sessions), q(per_session$session_len),
            sum(per_rater$n_sessions > 1), sum(modelled$session_index == 1), sum(modelled$session_index > 1),
            sprintf("%.3f", mean(modelled$offline)))), "session_summary")

# --- step 1: leave-one-rater-out predictions under the paper's model ---------------------
long <- apply_rater_rule(pos)
wide <- to_wide(long)
mod <- readRDS(file.path(DIRS$models, "grm.rds"))
stopifnot(identical(colnames(extract.mirt(mod, "data")), colnames(wide)),
          identical(dim(extract.mirt(mod, "data")), dim(wide)))
pred <- predict_ratings(mod, wide, long %>% select(product_id, rater_id, rating)) %>% filter(n_other >= 1)
base <- pred %>%
  inner_join(sess %>% select(product_id, rater_id, rating_order, session_index, session_pos, session_len, prev_rating),
             by = c("product_id", "rater_id")) %>%
  mutate(bin = cut(session_pos, S_BREAKS, labels = S_LABELS))
message(sprintf("04 sessions: %d ratings with a prediction, %d raters, %d sessions",
                nrow(base), n_distinct(base$rater_id), nrow(distinct(base, rater_id, session_index))))

# within-rater deviations are recomputed inside every sample
samples <- list(all_sessions = base,
                later_sessions = base %>% filter(session_index > 1),
                unbatched_raters = base %>% filter(!rater_id %in% batch_raters))
samples <- lapply(samples, add_signature_columns)

boot_ci <- function(stat_fun, raters, n_boot = N_BOOT) {
  est <- stat_fun(raters)
  bs <- vapply(seq_len(n_boot), function(b) stat_fun(sample(raters, replace = TRUE)), numeric(length(est)))
  data.frame(estimate = est, ci_low = apply(bs, 1, quantile, 0.025, na.rm = TRUE),
             ci_high = apply(bs, 1, quantile, 0.975, na.rm = TRUE))
}

# --- A. signatures by position within the session ----------------------------------------
set.seed(SEED)
bins <- bind_rows(lapply(names(samples), function(s) {
  ss <- suff_stats(samples[[s]], rater_id, bin)
  by_rater <- split(ss, ss$rater_id)
  raters <- names(by_rater)
  bind_rows(lapply(S_LABELS, function(b) {
    f <- function(r) pooled_stats(bind_rows(by_rater[r]) %>% filter(bin == b))
    cur <- ss %>% filter(bin == b)
    data.frame(sample = s, bin = b, n_ratings = sum(cur$n), n_raters = nrow(cur), n_with_previous = sum(cur$n_prev),
               statistic = names(f(raters)), boot_ci(f, raters), row.names = NULL)
  }))
}))
write_out(bins, "session_bins")

set.seed(SEED)
bins_vs_late <- bind_rows(lapply(names(samples), function(s) {
  ss <- suff_stats(samples[[s]], rater_id, bin)
  ss <- ss %>% filter(rater_id %in% unique(ss$rater_id[ss$bin == S_REF]))
  by_rater <- split(ss, ss$rater_id)
  bind_rows(lapply(setdiff(S_LABELS, S_REF), function(b) {
    f <- function(r) {
      d <- bind_rows(by_rater[r])
      (pooled_stats(d %>% filter(bin == b)) - pooled_stats(d %>% filter(bin == S_REF)))[SIGNATURES]
    }
    data.frame(sample = s, bin = b, n_raters = length(by_rater), statistic = SIGNATURES,
               boot_ci(f, names(by_rater)), row.names = NULL)
  }))
}))
write_out(bins_vs_late, "session_bins_vs_late")

# --- B. first k ratings of a session versus later ratings: within-rater permutation ------
first_k_stats <- function(d, pos) {
  vapply(K_SESS, function(k) {
    part <- function(e) c(mean(d$z2_w[e]), mean(d$resid_w[e]), sum(d$comp_w[e] * d$ec[e]) / sum(d$ec[e]^2),
                          mean(d$ext_w[e]), mean(d$top_w[e]),
                          sum(d$con_w[e] * d$prev_c[e], na.rm = TRUE) / sum(d$prev_c[e]^2, na.rm = TRUE))
    part(pos <= k) - part(pos > k)
  }, numeric(length(SIGNATURES)))
}
set.seed(SEED)
first_k <- bind_rows(lapply(names(samples), function(s) {
  d <- samples[[s]]
  obs <- first_k_stats(d, d$session_pos)
  idx <- split(seq_len(nrow(d)), d$rater_id)
  perm <- replicate(N_PERM, {
    p <- d$session_pos
    for (i in idx) p[i] <- p[i][sample.int(length(i))]
    first_k_stats(d, p)
  })
  sdp <- apply(perm, c(1, 2), sd)
  p_single <- (apply(abs(perm) >= as.vector(abs(obs)), c(1, 2), sum) + 1) / (N_PERM + 1)
  max_perm <- apply(sweep(abs(perm), c(1, 2), sdp, "/"), c(1, 3), max)
  p_max <- vapply(seq_along(SIGNATURES), function(i)
    (sum(max_perm[i, ] >= max(abs(obs[i, ]) / sdp[i, ])) + 1) / (N_PERM + 1), numeric(1))
  bind_rows(lapply(seq_along(K_SESS), function(j) {
    data.frame(sample = s, k = K_SESS[j], n_first = sum(d$session_pos <= K_SESS[j]),
               n_later = sum(d$session_pos > K_SESS[j]), n_raters = n_distinct(d$rater_id),
               n_sessions = nrow(distinct(d, rater_id, session_index)), statistic = SIGNATURES,
               difference = obs[, j], null_sd = sdp[, j],
               null_q025 = apply(perm[, j, ], 1, quantile, 0.025), null_q975 = apply(perm[, j, ], 1, quantile, 0.975),
               p = p_single[, j], p_adjusted_over_k = p_max, n_permutations = N_PERM)
  }))
}))
write_out(first_k, "session_first_k")

# --- C. mixed models: trend within the session, adjusted for the position in the whole sequence
model_rows <- bind_rows(lapply(names(samples), function(s) {
  d <- samples[[s]] %>% mutate(lsess = log2(session_pos) - mean(log2(session_pos)),
                               lpos = log2(rating_order) - mean(log2(rating_order)),
                               theta_c = theta_loo - mean(theta_loo),
                               rating_f = factor(rating, levels = SCALE_MIN:SCALE_MAX, ordered = TRUE))
  grab <- function(coefs, term, model, meaning) {
    data.frame(sample = s, model = model, term = term, meaning = meaning,
               estimate = coefs[term, 1], se = coefs[term, 2],
               ci_low = coefs[term, 1] - 1.96 * coefs[term, 2], ci_high = coefs[term, 1] + 1.96 * coefs[term, 2],
               p = 2 * pnorm(-abs(coefs[term, 1] / coefs[term, 2])))
  }
  out <- list()
  m_clmm <- tryCatch(clmm(rating_f ~ theta_c * lsess + theta_c * lpos + (1 + theta_c | rater_id), data = d, Hess = TRUE),
                     error = function(e) { message("  clmm failed: ", conditionMessage(e)); NULL })
  if (!is.null(m_clmm)) {
    cf <- coef(summary(m_clmm))
    out$a <- grab(cf, "theta_c:lsess", "ordinal mixed model", "discrimination: change of the slope on the leave-one-out score per doubling of the position in the session (calibration predicts > 0)")
    out$b <- grab(cf, "lsess", "ordinal mixed model", "severity: shift of the rating (logit) per doubling of the position in the session")
  }
  m_comp <- lmer(resid ~ ec * lsess + ec * lpos + (1 + ec | rater_id), data = d)
  out$c <- grab(coef(summary(m_comp)), "ec:lsess", "linear mixed model", "compression: change of the residual slope per doubling of the position in the session (calibration predicts > 0)")
  out$d <- grab(coef(summary(m_comp)), "lsess", "linear mixed model", "severity: shift of the residual (scale points) per doubling of the position in the session")
  out$e <- grab(coef(summary(lmer(z2 ~ lsess + lpos + (1 | rater_id), data = d))), "lsess", "linear mixed model",
                "noise: change of the squared standardised residual per doubling of the position in the session (calibration predicts < 0)")
  out$f <- grab(coef(summary(lmer(ext ~ lsess + lpos + (1 | rater_id), data = d))), "lsess", "linear mixed model",
                "extremity: change of |rating - rater median| beyond expectation per doubling of the position in the session (calibration predicts > 0)")
  bind_rows(out)
}))
write_out(model_rows, "session_model")

# --- step 2: refits without the first k ratings of every session ---------------------------
if (Sys.getenv("CALIB_SKIP_REFITS") != "1") {
  status <- system2("Rscript", file.path(HERE, "R", "02_burnin_refits.R"),
                    env = c(paste0("CALIB_INPUT_POS=", f_sess), "CALIB_TAG=_session", paste0("CALIB_K=", K_REFIT)))
  if (status != 0) stop("02_burnin_refits.R failed for the session data")
}
message("04 sessions: done")
