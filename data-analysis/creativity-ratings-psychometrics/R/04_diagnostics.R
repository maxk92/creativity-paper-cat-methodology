# ============================================================
# Diagnostic sensitivity analyses on the final saved models (added 2026-12-08).
# Runs after R/01 ... R/03 and before the display notebooks:
#   Rscript R/04_diagnostics.R          (or: bash run_diagnostics.sh)
# It fits no primary model again. It reads results/data/ratings_wide.csv and
# results/models/grm.rds and runs, each with the seed of the pipeline:
#   R/diagnostics/04_common_support_sensitivity.R    four models, raters with all 7 categories
#   R/diagnostics/05_transformed_draw_sensitivity.R  transformed-parameter draws vs accepted draws
#   R/diagnostics/06_fit_model_reference.R           fit diagnostics under the fitted GRM
# and writes one row per diagnostic to results/logs/diagnostic_manifest.csv (inputs,
# seed, replication counts, code version, software). The display notebook 03 stops if
# that manifest does not belong to the run in results/logs/run_manifest.csv
# (jrt_display.check_diagnostics).
#
# JRT_RESULTS=<folder> reads and writes another results folder. JRT_QUICK=1 lowers the
# draws and replications for a test; a quick run refuses to write into a folder that
# holds full diagnostics, and its outputs are rejected by the notebook check.
# JRT_DIAGNOSTICS=04,06 runs a subset (the manifest keeps the rows of the others).
# ============================================================
source(if (file.exists("R/jrt_functions.R")) "R/jrt_functions.R" else file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])), "jrt_functions.R"))

DIAG_N_DRAWS <- if (QUICK) 20L else 200L   # parameter draws per method (script 05)
DIAG_N_REPS <- if (QUICK) 10L else 100L    # simulated data sets (script 06)
DIAG <- list(
  "04" = list(file = "04_common_support_sensitivity.R", name = "04_common_support_sensitivity", n_draws = NA, n_reps = NA),
  "05" = list(file = "05_transformed_draw_sensitivity.R", name = "05_transformed_draw_sensitivity", n_draws = DIAG_N_DRAWS, n_reps = NA),
  "06" = list(file = "06_fit_model_reference.R", name = "06_fit_model_reference", n_draws = NA, n_reps = DIAG_N_REPS))
sel <- Sys.getenv("JRT_DIAGNOSTICS"); sel <- if (nzchar(sel)) strsplit(sel, ",")[[1]] else names(DIAG)
stopifnot(all(sel %in% names(DIAG)))

sha <- function(f) if (file.exists(f)) unname(tools::sha256sum(f)) else NA_character_
wide_csv <- file.path(DIRS$data, "ratings_wide.csv"); grm_rds <- file.path(DIRS$models, "grm.rds")
run_f <- file.path(DIRS$logs, "run_manifest.csv"); diag_f <- file.path(DIRS$logs, "diagnostic_manifest.csv")
if (!file.exists(run_f) || !file.exists(grm_rds)) stop("No run manifest or saved GRM in ", RES, ": run the pipeline (R/01 ... R/03) first.")
run <- read.csv(run_f, stringsAsFactors = FALSE, colClasses = "character")
if (length(unique(run$ratings_wide_sha256)) != 1 || !identical(unique(run$ratings_wide_sha256), sha(wide_csv)))
  stop("results/data/ratings_wide.csv is not the matrix of the run in run_manifest.csv: re-run the pipeline.")
if (!QUICK && any(toupper(run$quick) == "TRUE")) stop("The saved models come from a quick run: not a basis for the diagnostics.")
old <- if (file.exists(diag_f)) read.csv(diag_f, stringsAsFactors = FALSE, colClasses = "character") else NULL
if (QUICK && !is.null(old) && any(toupper(old$quick) != "TRUE"))
  stop("JRT_QUICK run refused: ", diag_f, " holds full diagnostics. Set JRT_RESULTS to another folder for a test.")

git <- tryCatch(system2("git", c("-C", shQuote(ROOT), "rev-parse", "HEAD"), stdout = TRUE, stderr = FALSE)[1], error = function(e) NA_character_, warning = function(w) NA_character_)
dirty <- tryCatch(length(system2("git", c("-C", shQuote(ROOT), "status", "--porcelain", "--", "R"), stdout = TRUE, stderr = FALSE)) > 0, error = function(e) NA, warning = function(w) NA)
pk <- c("mirt", "sirt", "MASS")
for (k in sel) {
  d <- DIAG[[k]]; f <- file.path(ROOT, "R", "diagnostics", d$file)
  message("\n>> diagnostics/", d$file, "  (", format(Sys.time(), "%H:%M:%S"), ")")
  set.seed(SEED)
  sys.source(f, envir = new.env(parent = globalenv()))
  row <- data.frame(
    script = d$name, finished = format(Sys.time(), "%Y-%m-%d %H:%M:%S"),
    input_sha256 = unique(run$input_sha256)[1], ratings_wide_sha256 = sha(wide_csv), grm_rds_sha256 = sha(grm_rds),
    script_sha256 = sha(f), functions_sha256 = sha(file.path(ROOT, "R", "jrt_functions.R")),
    git_commit = git, r_code_modified_since_commit = dirty, seed = SEED, quick = QUICK,
    n_draws = d$n_draws, n_reps = d$n_reps, r_version = paste(R.version$major, R.version$minor, sep = "."),
    packages = paste(vapply(pk, function(p) paste(p, as.character(packageVersion(p))), ""), collapse = "; "),
    stringsAsFactors = FALSE)
  row[] <- lapply(row, as.character)
  old <- if (!is.null(old) && identical(names(old), names(row))) rbind(old[old$script != d$name, ], row) else row
  old <- old[order(old$script), ]
  write.csv(old, diag_f, row.names = FALSE)
  message("  wrote ", sub(paste0(ROOT, "/"), "", diag_f, fixed = TRUE))
}
