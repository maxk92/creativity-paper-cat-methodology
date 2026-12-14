source("R/jrt_functions.R")
wide_df <- read_csv(file.path(DIRS$data, "ratings_wide.csv"), show_col_types = FALSE, col_types = cols(product_id = "c", .default = "i"))
wide <- as.matrix(wide_df[, -1]); mod <- readRDS(file.path(DIRS$models, "grm.rds"))
raters <- colnames(wide); J <- length(raters)
md <- extract.mirt(mod, "data"); cat("R27 values in model@Data$data:", sort(unique(na.omit(md[, "R27"]))), " R33:", sort(unique(na.omit(md[, "R33"]))), "\n")
mins <- extract.mirt(mod, "mins"); K <- extract.mirt(mod, "K")
# manual EAP: pattern values are SIMDATA codes: mins + 0..K-1
quad <- seq(-6, 6, length.out = 61); w <- dnorm(quad); w <- w / sum(w)
PT <- lapply(seq_len(J), function(j) probtrace(extract.item(mod, j), matrix(quad)))
manual <- function(pat) { L <- matrix(1, nrow(pat), length(quad))
  for (j in seq_len(J)) { idx <- pat[, j] - mins[j] + 1L; obs <- !is.na(idx); if (any(obs)) L[obs, ] <- L[obs, ] * t(PT[[j]][, idx[obs], drop = FALSE]) }
  post <- sweep(L, 2, w, "*"); post <- post / rowSums(post); e <- as.vector(post %*% quad); cbind(F1 = e, SE_F1 = sqrt(as.vector(post %*% quad^2) - e^2)) }
fp <- function(pat) fscores(mod, response.pattern = pat, method = "EAP", append_response.pattern = FALSE, verbose = FALSE)
blank <- function(n) matrix(NA_integer_, n, J, dimnames = list(NULL, raters))
cat("\n-- Test A: multi-row pattern, column R02 (K=7) contains only values 3 and 5\n")
p <- blank(2); p[, "R02"] <- c(3L, 5L); print(cbind(fscores = fp(p)[, "F1"], manual = manual(p)[, "F1"]))
cat("-- Test B: column R02 only {2,3,4,5,6} (lowest absent)\n")
p <- blank(5); p[, "R02"] <- 2:6; print(cbind(fscores = fp(p)[, "F1"], manual = manual(p)[, "F1"]))
cat("-- Test C: full set 0..6 for R02\n")
p <- blank(7); p[, "R02"] <- 0:6; print(cbind(fscores = fp(p)[, "F1"], manual = manual(p)[, "F1"]))
cat("-- Test D: single-row patterns, R02 = 3 and R02 = 5 separately\n")
for (v in c(3L, 5L)) { p <- blank(1); p[, "R02"] <- v; cat(v, ":", fp(p)[, "F1"], " manual", manual(p)[, "F1"], "\n") }
cat("-- Test E: R33 (mins=1) simdata codes 1..6 full\n")
p <- blank(6); p[, "R33"] <- 1:6; print(cbind(fscores = fp(p)[, "F1"], manual = manual(p)[, "F1"]))
cat("-- Test F: R27 simdata codes 0..4 full\n")
p <- blank(5); p[, "R27"] <- 0:4; print(cbind(fscores = fp(p)[, "F1"], manual = manual(p)[, "F1"]))
# Realistic: projection replicate at k = 1, 2, 4
for (k in c(1, 2, 4, 10)) {
  set.seed(100 + k); th <- rnorm(2000); sim <- simdata(model = mod, Theta = matrix(th))
  sel <- matrix(FALSE, 2000, J); for (i in 1:2000) sel[i, sample.int(J, k)] <- TRUE; sim[!sel] <- NA
  incomplete <- sum(vapply(seq_len(J), function(j) length(unique(na.omit(sim[, j]))) < K[j], logical(1)))
  lowmiss <- sum(vapply(seq_len(J), function(j) min(sim[, j], na.rm = TRUE) > mins[j], logical(1)))
  a <- fp(sim); m <- manual(sim)
  rel <- function(f) var(f[, 1]) / (var(f[, 1]) + mean(f[, 2]^2))
  cat(sprintf("k=%d: raters with incomplete simulated category set %d (lowest missing %d); max|EAP diff| %.4f; share rows |diff|>1e-3 %.3f; rel fscores %.4f manual %.4f; r2 fscores %.4f manual %.4f\n",
              k, incomplete, lowmiss, max(abs(a[, 1] - m[, 1])), mean(abs(a[, 1] - m[, 1]) > 1e-3), rel(a), rel(m), cor(a[, 1], th)^2, cor(m[, 1], th)^2))
}
