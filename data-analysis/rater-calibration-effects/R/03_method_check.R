# ============================================================
# 03 Method check: can steps 1 and 2 find a calibration effect of known size?
#
# Ratings are simulated from the fitted GRM on the real design (same raters,
# products, positions), once without any position effect ("sim_null") and once
# with a planted calibration effect ("sim_planted"): in each rater's first
# PLANT_K ratings the rater responds to PLANT_FACTOR x theta instead of theta,
# i.e. compresses toward the middle with halved discrimination.
# Steps 1 and 2 are then run unchanged on both data sets (outputs carry the tag).
# ============================================================
source(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])), "calib_functions.R"))

PLANT_K <- 20L
PLANT_FACTOR <- 0.5
script_dir <- file.path(HERE, "R")

pos <- read_positions()
long <- apply_rater_rule(pos)
wide <- to_wide(long)
mod <- readRDS(file.path(DIRS$models, "grm.rds"))
stopifnot(identical(colnames(extract.mirt(mod, "data")), colnames(wide)))

simulate <- function(plant, seed) {
  set.seed(seed)
  theta <- setNames(rnorm(nrow(wide)), rownames(wide))
  sim <- long
  for (j in seq_len(ncol(wide))) {
    rows <- which(long$rater_id == colnames(wide)[j])
    used <- sort(unique(wide[!is.na(wide[, j]), j]))
    th <- theta[long$product_id[rows]]
    if (plant) th <- ifelse(long$rating_order[rows] <= PLANT_K, PLANT_FACTOR * th, th)
    P <- probtrace(extract.item(mod, j), matrix(th))
    u <- runif(length(rows))
    cat_idx <- 1L + rowSums(u > t(apply(P, 1, cumsum))[, -ncol(P), drop = FALSE])
    sim$rating[rows] <- used[cat_idx] + SCALE_MIN
  }
  sim
}

for (cond in c("sim_null", "sim_planted")) {
  sim <- simulate(plant = cond == "sim_planted", seed = SEED + 1L)
  f <- write_out(sim, paste0("rating_positions_", cond), OUT_DATA)
  env <- c(paste0("CALIB_INPUT_POS=", f), paste0("CALIB_TAG=_", cond),
           paste0("CALIB_MODEL=", file.path(OUT_MODELS, "none.rds")),
           "CALIB_K=10,20,40", "CALIB_NCONTROL=30")
  for (s in c("01_position_effects.R", "02_burnin_refits.R")) {
    message("03 method check: ", cond, " / ", s)
    status <- system2("Rscript", file.path(script_dir, s), env = env)
    if (status != 0) stop(s, " failed for ", cond)
  }
}
writeLines(sprintf("plant_k,plant_factor\n%d,%s", PLANT_K, PLANT_FACTOR), file.path(OUT, "method_check_settings.csv"))
message("03 method check: done")
