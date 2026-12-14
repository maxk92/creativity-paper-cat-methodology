# ============================================================
# 05 Session starts: downward shift or compression toward the middle?
#
# Ratings are right-skewed (most ratings are 1-3), so "lower" can mean "more extreme
# at the bottom". This splits each rater's actions into thirds by predicted rating
# (leave-one-rater-out, from 01_position_effects.R) and compares the residual of the
# first k ratings of a session with later ratings in each third. Compression predicts
# lower residuals for strong actions and HIGHER residuals for weak actions; a shift
# lowers both. Model-free category shares are added.
# Within-rater deviations; p from 5000 permutations of the order within raters.
# Input: results/data/rating_residuals.csv, results/data/rating_positions_session.csv
# Output: results/session_shift_vs_compression.csv, results/rating_distribution.csv
# ============================================================
source(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])), "calib_functions.R"))
N_PERM <- if (QUICK) 200L else 5000L
res <- read_csv(file.path(OUT_DATA, "rating_residuals.csv"), show_col_types = FALSE,
                col_types = cols(product_id = "c", rater_id = "c", .default = "?"))
sess <- read_csv(file.path(OUT_DATA, "rating_positions_session.csv"), show_col_types = FALSE,
                 col_types = cols(product_id = "c", rater_id = "c", .default = "?"))
write_out(res %>% count(rating) %>% mutate(share = n / sum(n)), "rating_distribution")

d <- res %>% select(product_id, rater_id, rating, expected, resid) %>%
  inner_join(sess %>% select(product_id, rater_id, spos = rating_order), by = c("product_id", "rater_id")) %>%
  group_by(rater_id) %>%
  mutate(third = ntile(expected, 3), r_w = resid - mean(resid),
         s1 = (rating == 1) - mean(rating == 1), s12 = (rating <= 2) - mean(rating <= 2),
         s57 = (rating >= 5) - mean(rating >= 5)) %>% ungroup()
QUANT <- c(resid_low_predicted = "Residual, weakest third of actions",
           resid_mid_predicted = "Residual, middle third",
           resid_high_predicted = "Residual, strongest third of actions",
           share_rating_1 = "Share of rating 1", share_rating_1_2 = "Share of ratings 1-2",
           share_rating_5_7 = "Share of ratings 5-7")
stat <- function(early) {
  dd <- function(x, sel = TRUE) mean(x[early & sel]) - mean(x[!early & sel])
  c(dd(d$r_w, d$third == 1), dd(d$r_w, d$third == 2), dd(d$r_w, d$third == 3), dd(d$s1), dd(d$s12), dd(d$s57))
}
set.seed(SEED)
idx <- split(seq_len(nrow(d)), d$rater_id)
out <- bind_rows(lapply(c(5L, 10L), function(k) {
  obs <- stat(d$spos <= k)
  perm <- replicate(N_PERM, { p <- d$spos; for (i in idx) p[i] <- p[i][sample.int(length(i))]; stat(p <= k) })
  data.frame(k = k, n_first = sum(d$spos <= k), quantity = names(QUANT), label = QUANT, difference = obs,
             p = (rowSums(abs(perm) >= abs(obs)) + 1) / (N_PERM + 1), n_permutations = N_PERM, row.names = NULL)
}))
write_out(out, "session_shift_vs_compression")
message("05 shift vs compression: done")
