# ============================================================
# 00 Rating positions: where in a rater's sequence was each rating given?
#
#   rating_order  position among the rater's cleaned ratings (the unit a burn-in
#                 rule would be stated in; primary)
#   trial_index   position among all clips the rater saw, including clips flagged
#                 "action not recognised" and overwritten entries
#   tied          the timestamp is shared with another entry of the same rater
#                 (batched uploads of R03, R06, R13): order inside a batch is unknown
#
# Sheet row order is no tie-breaker (it runs backwards in time for most raters),
# so ties are ordered by action_id: arbitrary, but reproducible.
# Output: results/data/rating_positions.csv (gitignored), results/order_quality.csv
# ============================================================
source(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])), "calib_functions.R"))

clean <- read_csv(INPUT_CSV, show_col_types = FALSE,
                  col_types = cols(action_id = "c", rater_id = "c", timestamp = "c", .default = "?")) %>%
  transmute(product_id = action_id, rater_id, rating = as.integer(rating_numeric),
            timestamp_chr = timestamp, timestamp = as.POSIXct(timestamp, tz = "UTC"))
stopifnot(!anyNA(clean$timestamp), !any(duplicated(clean[, c("product_id", "rater_id")])))

# All entries of the raw export, with the same account merges and pseudonyms as notebook 00.
raw_dir <- file.path(PSY, "data", "raw")
merges <- read_csv(file.path(raw_dir, "rater_account_merges.csv"), col_types = cols(.default = "c"))
key <- read_csv(file.path(raw_dir, "rater_pseudonym_key.csv"), col_types = cols(.default = "c"))
raw <- read_csv(file.path(raw_dir, "ratings_long_raw.csv"), show_col_types = FALSE,
                col_types = cols(user_id = "c", id = "c", timestamp = "c", .default = "?")) %>%
  mutate(user = ifelse(user_id %in% merges$duplicate_user_id,
                       merges$canonical_user_id[match(user_id, merges$duplicate_user_id)], user_id),
         rater_id = key$rater_id[match(user, key$original_rater_id)],
         ts = as.POSIXct(timestamp, tz = "UTC"), offline = device_type == "local") %>%
  filter(!is.na(rater_id), !is.na(ts)) %>%
  arrange(rater_id, ts, id) %>%
  group_by(rater_id) %>%
  mutate(trial_index = row_number(), tied = duplicated(ts) | duplicated(ts, fromLast = TRUE)) %>%
  ungroup() %>%
  transmute(rater_id, product_id = id, ts, trial_index, tied, offline)

pos <- clean %>%
  left_join(raw, by = c("rater_id", "product_id", "timestamp" = "ts")) %>%
  arrange(rater_id, timestamp, product_id) %>%
  group_by(rater_id) %>% mutate(rating_order = row_number()) %>% ungroup()
stopifnot(nrow(pos) == nrow(clean), !anyNA(pos$trial_index))

write_out(pos %>% select(product_id, rater_id, rating, timestamp, rating_order, trial_index, tied, offline),
          "rating_positions", OUT_DATA)

quality <- pos %>% group_by(rater_id) %>%
  summarise(n_ratings = n(),
            n_clips_seen = max(trial_index),
            share_offline = mean(offline),
            n_tied = sum(tied),
            first_tied_position = if (any(tied)) min(rating_order[tied]) else NA_integer_,
            n_tied_in_first_100 = sum(tied & rating_order <= 100),
            n_rating_days = n_distinct(as.Date(timestamp)),
            .groups = "drop") %>%
  mutate(order_ambiguous = n_tied > 0) %>%
  arrange(factor(rater_id, levels = rater_order(rater_id)))
write_out(quality, "order_quality")
message(sprintf("00 order: %d ratings, %d raters; tied timestamps in %s (first tied position %s)",
                nrow(pos), n_distinct(pos$rater_id),
                paste(quality$rater_id[quality$order_ambiguous], collapse = ", "),
                paste(quality$first_tied_position[quality$order_ambiguous], collapse = ", ")))
