# ============================================================
# Diagnostic sensitivity 05: conditional intervals from transformed-parameter draws against a replay of the accepted draws
# Promoted on 2026-12-08 from the verification script
# tests/verification_2026-12-08/05_parameter_draws.R (procedure unchanged; the exports were added).
# Run through R/04_diagnostics.R (bash run_diagnostics.sh), which sets the paths, the
# replication counts and writes results/logs/diagnostic_manifest.csv.
# Reads results/data/ratings_wide.csv and results/models/grm.rds; writes to results/supplement/:
#   transformed_draw_reliability_sensitivity.csv, transformed_draw_information_sensitivity.csv,
#   transformed_draw_replicates.csv (every draw of both methods, for exact regeneration)
# ============================================================
if (!exists("DIRS")) source("R/jrt_functions.R")
wide_df <- read_csv(file.path(DIRS$data, "ratings_wide.csv"), show_col_types = FALSE, col_types = cols(product_id = "c", .default = "i"))
wide <- as.matrix(wide_df[, -1]); rownames(wide) <- wide_df$product_id; storage.mode(wide) <- "integer"
mod <- readRDS(file.path(DIRS$models, "grm.rds")); raters <- colnames(wide); N <- nrow(wide)
V <- vcov(mod); sv <- mod2values(mod)
par_idx <- match(as.integer(sub(".*\\.", "", colnames(V))), sv$parnum)
item_rows <- split(seq_len(nrow(sv)), sv$item)[raters]
ev <- eigen(V, symmetric = TRUE, only.values = TRUE)$values
cat(sprintf("vcov: %d x %d, symmetric %s, min eigen %.3e, max %.3e, cond %.1f\n", nrow(V), ncol(V), isSymmetric(unname(V), tol = 1e-8), min(ev), max(ev), max(ev) / min(ev)))
reason <- function(values) t(vapply(item_rows, function(r) { a <- values[r][sv$name[r] == "a1"]; dd <- values[r][grepl("^d\\d+$", sv$name[r])]
  c(a_nonpos = a <= 0, d_unordered = !all(diff(dd) < 0)) }, logical(2)))
# 1. replay the pipeline's RNG stream (mvrnorm per attempt, sample.int(N) per accepted draw)
set.seed(SEED); acc <- 0L; rej <- 0L; R <- list(); accepted <- logical(); draws <- list()
N_ACCEPT <- 200L  # as in R/01_grm.R; the replay must reproduce the pipeline's accepted draws
while (acc < N_ACCEPT) { values <- sv$value; values[par_idx] <- MASS::mvrnorm(1, sv$value[par_idx], V); rs <- reason(values)
  ok <- !any(rs); R[[length(R) + 1]] <- rs; accepted <- c(accepted, ok); draws[[length(draws) + 1]] <- values[par_idx]
  if (ok) { acc <- acc + 1L; invisible(sample.int(N, replace = TRUE)) } else rej <- rej + 1L }
cat(sprintf("replay: accepted %d, rejected %d of %d attempts (%.1f%%)\n", acc, rej, acc + rej, 100 * rej / (acc + rej)))
A <- simplify2array(R)  # rater x reason x attempt
n_att <- dim(A)[3]
any_a <- apply(A[, "a_nonpos", , drop = FALSE], 3, any); any_d <- apply(A[, "d_unordered", , drop = FALSE], 3, any)
cat(sprintf("attempts with any a<=0: %d; any unordered intercepts: %d; both: %d; a only: %d; d only: %d\n", sum(any_a), sum(any_d), sum(any_a & any_d), sum(any_a & !any_d), sum(any_d & !any_a)))
n_bad_raters <- apply(A[, "a_nonpos", ] | A[, "d_unordered", ], 2, sum)
cat("number of offending raters per rejected attempt:"); print(table(n_bad_raters[!accepted]))
per <- data.frame(rater_id = raters, n_ratings = colSums(!is.na(wide)), K = extract.mirt(mod, "K"),
                  share_a_nonpos = rowMeans(A[, "a_nonpos", ]), share_d_unordered = rowMeans(A[, "d_unordered", ]),
                  sole_cause = vapply(seq_along(raters), function(j) sum((A[j, 1, ] | A[j, 2, ]) & n_bad_raters == 1), numeric(1)))
per <- per[order(-(per$share_a_nonpos + per$share_d_unordered)), ]
cat("\nper-rater share of ALL attempts that are invalid for that rater (top 12):\n"); print(head(per, 12), row.names = FALSE, digits = 3)
cat("raters never invalid:", sum(per$share_a_nonpos + per$share_d_unordered == 0), "of 40\n")
# (per-rater rejection shares: the pipeline writes them as parameter_draw_rejections_by_rater.csv)
# analytic: P(adjacent intercepts cross) per pair under the normal approx
est <- sv$value[par_idx]; nm <- sv$name[par_idx]; it <- sv$item[par_idx]
pc <- do.call(rbind, lapply(raters, function(r) { i <- which(it == r & grepl("^d", nm)); if (length(i) < 2) return(NULL)
  do.call(rbind, lapply(seq_len(length(i) - 1), function(k) { dif <- est[i[k]] - est[i[k + 1]]; v <- V[i[k], i[k]] + V[i[k + 1], i[k + 1]] - 2 * V[i[k], i[k + 1]]
    data.frame(rater_id = r, pair = paste0(nm[i[k]], ">", nm[i[k + 1]]), diff = dif, se = sqrt(v), p_cross = pnorm(-dif / sqrt(v))) })) }))
pc <- pc[order(-pc$p_cross), ]; cat("\nadjacent intercept pairs most likely to cross (analytic normal approx):\n"); print(head(pc, 10), row.names = FALSE, digits = 3)
cat(sprintf("product over all pairs of (1 - p_cross), i.e. acceptance if independent: %.3f; x P(all a>0)\n", prod(1 - pc$p_cross)))
# shift of accepted draws relative to the MLE in SE units
D <- do.call(rbind, draws); z_acc <- (colMeans(D[accepted, ]) - est) / sqrt(diag(V)); 
cat(sprintf("\nmean of accepted draws vs MLE in SE units: max |z| %.2f; params with |z| > 0.25: %d of %d\n", max(abs(z_acc)), sum(abs(z_acc) > .25), length(est)))
o <- order(-abs(z_acc))[1:8]; print(data.frame(item = it[o], par = nm[o], est = est[o], se = sqrt(diag(V))[o], z_shift = z_acc[o], sd_ratio = apply(D[accepted, o], 2, sd) / sqrt(diag(V))[o]), row.names = FALSE, digits = 3)
# 2. transformed-parameter draws (always valid): eta = log a, d1, log(d_{k-1} - d_k)
G <- matrix(0, length(est), length(est)); eta <- numeric(length(est))
for (r in raters) { ia <- which(it == r & nm == "a1"); id <- which(it == r & grepl("^d", nm))
  eta[ia] <- log(est[ia]); G[ia, ia] <- 1 / est[ia]; eta[id[1]] <- est[id[1]]; G[id[1], id[1]] <- 1
  for (k in seq_along(id)[-1]) { g <- est[id[k - 1]] - est[id[k]]; eta[id[k]] <- log(g); G[id[k], id[k - 1]] <- 1 / g; G[id[k], id[k]] <- -1 / g } }
Veta <- G %*% V %*% t(G)
back <- function(e) { out <- e; for (r in raters) { ia <- which(it == r & nm == "a1"); id <- which(it == r & grepl("^d", nm))
  out[ia] <- exp(e[ia]); out[id] <- e[id[1]] - c(0, cumsum(exp(e[id[-1]]))) }; out }
stopifnot(max(abs(back(eta) - est)) < 1e-10)
w_norm <- normal_weights(THETA_GRID)
stat_of <- function(vals_free, boot = TRUE) { sv_d <- sv; sv_d$value[par_idx] <- vals_free; sv_d$est <- FALSE
  mod_d <- suppressWarnings(mirt(wide, 1, itemtype = "graded", pars = sv_d, TOL = NaN, quadpts = MIRT_QUADPTS, verbose = FALSE))
  fs_d <- eap_scores(mod_d); b <- if (boot) sample.int(nrow(fs_d), replace = TRUE) else seq_len(nrow(fs_d)); ig <- rater_information(mod_d, THETA_GRID)
  list(empirical = var(fs_d[b, "F1"]) / (var(fs_d[b, "F1"]) + mean(fs_d[b, "SE_F1"]^2)), empirical_noboot = empirical_rel(fs_d),
       model_based = sum(w_norm * rel_from_info(rowSums(ig))) / sum(w_norm), area = colSums(ig * w_norm)) }
ND <- if (exists("DIAG_N_DRAWS")) DIAG_N_DRAWS else 200L
set.seed(SEED); n_tr_invalid <- 0L
tr <- lapply(seq_len(ND), function(i) { v <- back(MASS::mvrnorm(1, eta, Veta)); vals <- sv$value; vals[par_idx] <- v
  if (any(reason(vals))) n_tr_invalid <<- n_tr_invalid + 1L   # check only (no RNG use): transformed draws are valid by construction
  stat_of(v) })
cat("transformed draws that are not a valid GRM:", n_tr_invalid, "of", ND, "\n")
# and the pipeline's accepted draws again (same stream order is not needed here: reuse stored accepted draws)
set.seed(SEED + 1L); ac <- lapply(which(accepted)[seq_len(ND)], function(i) stat_of(D[i, ]))
q <- function(x) sprintf("[%.4f, %.4f]", quantile(x, .025), quantile(x, .975)); g <- function(l, n) vapply(l, `[[`, numeric(1), n)
cat("\n== intervals: accepted (truncated) draws vs transformed-parameter draws,", ND, "draws each\n")
for (n in c("empirical", "empirical_noboot", "model_based")) cat(sprintf("%-18s accepted %s (median %.4f) | transformed %s (median %.4f)\n", n, q(g(ac, n)), median(g(ac, n)), q(g(tr, n)), median(g(tr, n))))
ar_ac <- do.call(rbind, lapply(ac, `[[`, "area")); ar_tr <- do.call(rbind, lapply(tr, `[[`, "area"))
cmp <- data.frame(rater_id = raters, est = colSums(rater_information(mod, THETA_GRID) * w_norm), acc_lo = apply(ar_ac, 2, quantile, .025), acc_hi = apply(ar_ac, 2, quantile, .975),
                  tr_lo = apply(ar_tr, 2, quantile, .025), tr_hi = apply(ar_tr, 2, quantile, .975))
cmp$width_ratio <- (cmp$tr_hi - cmp$tr_lo) / (cmp$acc_hi - cmp$acc_lo)
cat("rater information interval width, transformed/accepted: median", round(median(cmp$width_ratio), 3), " range", round(range(cmp$width_ratio), 3), "\n")
print(cmp[order(-abs(log(cmp$width_ratio)))[1:8], ], row.names = FALSE, digits = 3)
# --- exports (added 2026-12-08) ---
qn <- function(x, p) unname(quantile(x, p))
rel_tab <- do.call(rbind, lapply(c("empirical", "empirical_noboot", "model_based"), function(n) data.frame(
  quantity = c(empirical = "empirical_reliability_with_product_resampling", empirical_noboot = "empirical_reliability_parameter_draws_only", model_based = "full_panel_reliability")[[n]],
  accepted_ci_low = qn(g(ac, n), .025), accepted_ci_high = qn(g(ac, n), .975), accepted_median = median(g(ac, n)),
  transformed_ci_low = qn(g(tr, n), .025), transformed_ci_high = qn(g(tr, n), .975), transformed_median = median(g(tr, n)),
  n_draws_accepted_replay = length(ac), n_draws_transformed = length(tr), n_transformed_invalid = n_tr_invalid,
  n_attempts_replay = acc + rej, n_rejected_replay = rej)))
save_csv(rel_tab, "transformed_draw_reliability_sensitivity", "supplement")
names(cmp) <- c("rater_id", "estimate", "accepted_ci_low", "accepted_ci_high", "transformed_ci_low", "transformed_ci_high", "width_ratio_transformed_to_accepted")
cmp$n_ratings <- colSums(!is.na(wide))
save_csv(cmp, "transformed_draw_information_sensitivity", "supplement")
reps <- function(l, method) { a <- do.call(rbind, lapply(l, `[[`, "area")); colnames(a) <- paste0("info_", raters)
  cbind(data.frame(method = method, draw = seq_along(l), empirical = g(l, "empirical"), empirical_noboot = g(l, "empirical_noboot"), model_based = g(l, "model_based")), a) }
save_csv(rbind(reps(ac, "accepted_replay"), reps(tr, "transformed")), "transformed_draw_replicates", "supplement")
