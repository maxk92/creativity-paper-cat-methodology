# ============================================================
# Shared settings and helpers for the rater calibration (burn-in) analysis.
# Sources the main pipeline's jrt_functions.R, so the model, its estimation
# settings and the rater exclusion rule are exactly those of the paper.
# ============================================================

this_file <- grep("^--file=", commandArgs(FALSE), value = TRUE)
HERE <- if (length(this_file)) {
  normalizePath(file.path(dirname(sub("^--file=", "", this_file[1])), ".."))
} else normalizePath(".")  # interactive use from the analysis folder
PSY <- normalizePath(file.path(HERE, "..", "creativity-ratings-psychometrics"))

# jrt_functions.R derives its root from --file=; hide it so the root is PSY.
local({
  owd <- setwd(PSY); on.exit(setwd(owd))
  assign("commandArgs", function(...) character(0), envir = globalenv())
  source(file.path("R", "jrt_functions.R"), local = globalenv())
  rm("commandArgs", envir = globalenv())
})

OUT <- file.path(HERE, "results")
OUT_DATA <- file.path(OUT, "data")      # rating-level tables (gitignored)
OUT_MODELS <- file.path(OUT, "models")  # fitted models (gitignored)
for (d in c(OUT, OUT_DATA, OUT_MODELS)) dir.create(d, recursive = TRUE, showWarnings = FALSE)
write_out <- function(x, name, dir = OUT) {
  path <- file.path(dir, paste0(name, ".csv"))
  readr::write_csv(as.data.frame(x), path, na = "NA")
  message("  wrote ", sub(paste0(HERE, "/"), "", path))
  invisible(path)
}

N_CORES <- as.integer(Sys.getenv("CALIB_CORES", "10"))
K_GRID <- c(5L, 10L, 15L, 20L, 30L, 40L, 50L, 75L, 100L)   # burn-in lengths
POS_BREAKS <- c(0, 5, 10, 20, 30, 50, 100, Inf)
POS_LABELS <- c("1-5", "6-10", "11-20", "21-30", "31-50", "51-100", "101+")
REF_BIN <- "101+"
PRED_GRID <- seq(-6, 6, length.out = 121)  # theta grid for predictive distributions
MAX_GAP_MIN <- 10  # "previous rating" = previous rating of the rater at most this many minutes earlier

pos_bin <- function(pos) cut(pos, POS_BREAKS, labels = POS_LABELS)

# --- data ----------------------------------------------------------------------
# Rating positions written by 00_order.R (one row per cleaned rating).
read_positions <- function() {
  read_csv(file.path(OUT_DATA, "rating_positions.csv"), show_col_types = FALSE,
           col_types = cols(product_id = "c", rater_id = "c", .default = "?"))
}

# The paper's rater rule, plus the estimability condition used in 02_comparison.R.
apply_rater_rule <- function(long) {
  keep <- long %>% group_by(rater_id) %>%
    summarise(n = n(), n_cat = n_distinct(rating), .groups = "drop") %>%
    filter(n >= MIN_RATINGS_PER_RATER, n_cat >= 2)
  long %>% filter(rater_id %in% keep$rater_id)
}

# products x raters, internal coding 0-6, NA = not rated (as in 01_grm.R).
to_wide <- function(long) {
  raters <- rater_order(unique(long$rater_id))
  wide_df <- long %>% transmute(product_id, rater_id, x = rating - SCALE_MIN) %>%
    pivot_wider(names_from = rater_id, values_from = x) %>% arrange(product_id)
  wide <- as.matrix(wide_df[, raters, drop = FALSE])
  storage.mode(wide) <- "integer"
  rownames(wide) <- wide_df$product_id
  wide
}

# --- predictive distribution of single ratings -----------------------------------
# Category probabilities of every rater on a theta grid, in the ORIGINAL categories
# (columns 1..7). mirt recodes the categories a rater used; categories a rater
# never used in the training data get probability 0.
rater_probs <- function(mod, wide, grid = PRED_GRID) {
  Th <- matrix(grid)
  setNames(lapply(seq_len(ncol(wide)), function(j) {
    used <- sort(unique(wide[!is.na(wide[, j]), j]))
    P <- probtrace(extract.item(mod, j), Th)
    stopifnot(ncol(P) == length(used))
    out <- matrix(0, length(grid), K_CATEGORIES)
    out[, used + 1L] <- P
    out
  }), colnames(wide))
}

# Predict each target rating from the OTHER raters' ratings of the same product:
#   p(x | others) = sum_q posterior_{-j}(q) * P_j(x | q),  prior theta ~ N(0, 1).
# The rater's own rating never enters the product's posterior, whether or not it
# is part of the training data. `target`: product_id, rater_id, rating (1..7).
# Returns target plus n_other (ratings of other raters in the training data),
# theta_loo, psd_loo, the predictive probabilities p1..p7, and derived residuals.
predict_ratings <- function(mod, wide, target, grid = PRED_GRID) {
  probs <- rater_probs(mod, wide, grid)
  raters <- colnames(wide)
  G <- length(grid)
  # log-likelihood contribution of every training rating on the grid
  contrib <- lapply(seq_along(raters), function(j) {
    x <- wide[, j]; has <- !is.na(x)
    m <- matrix(0, nrow(wide), G)
    m[has, ] <- t(log(pmax(probs[[j]][, x[has] + 1L, drop = FALSE], 1e-300)))
    m
  })
  total <- Reduce(`+`, contrib)
  n_rated <- rowSums(!is.na(wide))
  log_prior <- dnorm(grid, log = TRUE)
  out <- vector("list", length(raters))
  for (j in seq_along(raters)) {
    tg <- target[target$rater_id == raters[j], , drop = FALSE]
    if (!nrow(tg)) next
    row <- match(tg$product_id, rownames(wide))
    in_train <- !is.na(row)
    lp <- matrix(log_prior, nrow(tg), G, byrow = TRUE)
    n_other <- integer(nrow(tg))
    if (any(in_train)) {
      r <- row[in_train]
      lp[in_train, ] <- lp[in_train, , drop = FALSE] + total[r, , drop = FALSE] - contrib[[j]][r, , drop = FALSE]
      n_other[in_train] <- n_rated[r] - !is.na(wide[r, j])
    }
    post <- exp(lp - apply(lp, 1, max)); post <- post / rowSums(post)
    pred <- post %*% probs[[j]]  # targets x 7
    colnames(pred) <- paste0("p", SCALE_MIN:SCALE_MAX)
    theta <- as.vector(post %*% grid)
    out[[j]] <- cbind(tg, n_other = n_other, theta_loo = theta,
                      psd_loo = sqrt(pmax(as.vector(post %*% grid^2) - theta^2, 0)), pred)
  }
  res <- bind_rows(out)
  P <- as.matrix(res[, paste0("p", SCALE_MIN:SCALE_MAX)])
  cats <- SCALE_MIN:SCALE_MAX
  res$expected <- as.vector(P %*% cats)
  res$pred_var <- as.vector(P %*% cats^2) - res$expected^2
  res$resid <- res$rating - res$expected
  res$z <- res$resid / sqrt(res$pred_var)
  res$p_obs <- P[cbind(seq_len(nrow(res)), res$rating - SCALE_MIN + 1L)]
  res
}

# --- position statistics ----------------------------------------------------------
# Adds the per-rating quantities behind the four signatures. Everything "within
# rater" is a deviation from the rater's own average over all their ratings, so
# differences between raters cannot pass as position effects.
#   z2        squared standardised residual (noise; 1 if the model holds)
#   resid     observed - expected rating (severity shift)
#   ec        expected rating centred within rater; slope of resid on ec is the
#             compression index (negative = ratings pulled toward the rater's middle)
#   ext       |rating - rater median| minus its model expectation (extremity)
#   prev_c    previous rating centred within rater (contrast: negative slope of resid)
add_signature_columns <- function(tab) {
  cats <- SCALE_MIN:SCALE_MAX
  tab %>% group_by(rater_id) %>%
    group_modify(function(d, key) {
      med <- median(d$rating)
      P <- as.matrix(d[, paste0("p", cats)])
      d$z2 <- d$z^2
      d$ec <- d$expected - mean(d$expected)
      d$ext <- abs(d$rating - med) - as.vector(P %*% abs(cats - med))
      d$top <- as.integer(d$rating >= quantile(d$rating, 0.9, type = 1)) -
        as.vector(P[, cats >= quantile(d$rating, 0.9, type = 1), drop = FALSE] %*%
                    rep(1, sum(cats >= quantile(d$rating, 0.9, type = 1))))
      d$prev_c <- d$prev_rating - mean(d$rating)
      # within-rater deviations
      d$z2_w <- d$z2 - mean(d$z2)
      d$resid_w <- d$resid - mean(d$resid)
      d$ext_w <- d$ext - mean(d$ext)
      d$top_w <- d$top - mean(d$top)
      sxx <- sum(d$ec^2)
      beta <- if (sxx > 0) sum(d$resid_w * d$ec) / sxx else 0
      d$comp_w <- d$resid_w - beta * d$ec      # resid with the rater's own slope removed
      ok <- !is.na(d$prev_c)
      d$con_w <- NA_real_
      if (sum(ok) > 2 && var(d$prev_c[ok]) > 0) {
        pc <- d$prev_c[ok] - mean(d$prev_c[ok]); rw <- d$resid[ok] - mean(d$resid[ok])
        d$prev_c[ok] <- pc
        d$con_w[ok] <- rw - sum(rw * pc) / sum(pc^2) * pc
      }
      d
    }) %>% ungroup()
}

# Sufficient statistics per group (rater x bin), so that pooled statistics and
# cluster bootstraps are sums over rows.
suff_stats <- function(tab, ...) {
  tab %>% group_by(...) %>%
    summarise(n = n(), s_z2 = sum(z2), s_resid = sum(resid), s_ext = sum(ext), s_top = sum(top),
              s_xy = sum(resid * ec), s_xx = sum(ec^2),
              s_z2_w = sum(z2_w), s_resid_w = sum(resid_w), s_ext_w = sum(ext_w), s_top_w = sum(top_w),
              s_xy_w = sum(comp_w * ec),
              n_prev = sum(!is.na(prev_c)),
              s_py = sum(resid * prev_c, na.rm = TRUE), s_pp = sum(prev_c^2, na.rm = TRUE),
              s_py_w = sum(con_w * prev_c, na.rm = TRUE),
              .groups = "drop")
}
# Pooled statistics from (a subset or resample of) sufficient-statistic rows.
pooled_stats <- function(s) {
  c(noise = sum(s$s_z2) / sum(s$n), shift = sum(s$s_resid) / sum(s$n),
    compression = sum(s$s_xy) / sum(s$s_xx), extremity = sum(s$s_ext) / sum(s$n),
    top_share = sum(s$s_top) / sum(s$n), contrast = sum(s$s_py) / sum(s$s_pp),
    noise_w = sum(s$s_z2_w) / sum(s$n), shift_w = sum(s$s_resid_w) / sum(s$n),
    compression_w = sum(s$s_xy_w) / sum(s$s_xx), extremity_w = sum(s$s_ext_w) / sum(s$n),
    top_share_w = sum(s$s_top_w) / sum(s$n), contrast_w = sum(s$s_py_w) / sum(s$s_pp))
}
SIGNATURES <- c("noise", "shift", "compression", "extremity", "top_share", "contrast")

# Previous rating of the same rater (by position), if it was given at most
# MAX_GAP_MIN minutes earlier and neither timestamp is tied.
add_previous <- function(pos) {
  pos %>% arrange(rater_id, rating_order) %>% group_by(rater_id) %>%
    mutate(gap_min = as.numeric(difftime(timestamp, lag(timestamp), units = "mins")),
           prev_rating = ifelse(!is.na(gap_min) & gap_min <= MAX_GAP_MIN & !tied & !lag(tied),
                                lag(rating), NA_integer_)) %>%
    ungroup()
}

# --- model summaries for the refits ------------------------------------------------
rater_table <- function(mod, long) {
  raters <- colnames(extract.mirt(mod, "data"))
  cf <- coef(mod, IRTpars = TRUE, printSE = TRUE)
  fs <- eap_scores(mod)
  fit <- tryCatch(itemfit(mod, fit_stats = "infit", Theta = fs[, "F1", drop = FALSE], method = "EAP"),
                  error = function(e) NULL)
  area <- colSums(rater_information(mod, THETA_GRID) * normal_weights(THETA_GRID))
  bind_rows(lapply(raters, function(r) {
    m <- cf[[r]]; est <- m["par", ]
    se <- if ("SE" %in% rownames(m)) m["SE", ] else setNames(rep(NA_real_, length(est)), names(est))
    b <- est[grepl("^b", names(est))]
    x <- long$rating[long$rater_id == r]
    data.frame(rater_id = r, n_ratings = length(x), n_categories_used = n_distinct(x),
               a = est[["a"]], a_se = se[["a"]], b_first = b[[1]], b_last = b[[length(b)]],
               b_mean = mean(b), b_range = b[[length(b)]] - b[[1]],
               info_per_rating = area[[r]],
               infit = if (is.null(fit)) NA_real_ else fit$infit[fit$item == r],
               outfit = if (is.null(fit)) NA_real_ else fit$outfit[fit$item == r])
  }))
}
