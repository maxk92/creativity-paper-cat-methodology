source("R/jrt_functions.R"); suppressPackageStartupMessages(library(sirt))
wide_df <- read_csv(file.path(DIRS$data, "ratings_wide.csv"), show_col_types = FALSE, col_types = cols(product_id = "c", .default = "i"))
wide <- as.matrix(wide_df[, -1]); rownames(wide) <- wide_df$product_id; raters <- colnames(wide); J <- 40; K <- 7; N <- nrow(wide)
m1 <- readRDS(file.path(DIRS$models, "m1_rm_facets.rds")); m2 <- readRDS(file.path(DIRS$models, "m2_pcm.rds"))
m3 <- readRDS(file.path(DIRS$models, "m3_gpcm.rds")); grm <- readRDS(file.path(DIRS$models, "grm.rds"))
cat("== M1 (sirt) object\n")
cat("iter:", m1$iter, " maxiter arg:", if (!is.null(m1$maxiter)) m1$maxiter else "n/a", " deviance:", m1$deviance, " logLik:", as.numeric(logLik(m1)), "\n")
print(m1$ic[c("deviance", "n", "np", "np.item", "np.rater", "np.trait")[c("deviance", "n", "np", "np.item", "np.rater", "np.trait") %in% names(m1$ic)]])
cat("names(ic):", names(m1$ic), "\n")
cat("sum b.rater:", sum(m1$rater$b), " tau:", round(as.numeric(m1$tau.item[1, ]), 4), " sigma:", m1$sigma, " mu:", m1$mu, "\n")
cat("call args conv:", paste(names(m1$CALL), collapse = ","), "\n")
print(formals(sirt::rm.facets)[c("maxiter", "conv", "convdev", "skillspace", "PEM")[c("maxiter", "conv", "convdev", "skillspace", "PEM") %in% names(formals(sirt::rm.facets))]])
# independent marginal log-likelihood on a dense grid (Gauss-Hermite-free: rectangle rule, 2001 pts on [-10,10]*sd)
dense_ll <- function(loglik_fun, s2 = 1, n = 2001, lim = 10) {
  z <- seq(-lim, lim, length.out = n) * sqrt(s2); w <- dnorm(z, sd = sqrt(s2)); w <- w / sum(w)
  Lp <- loglik_fun(z)                    # N x n matrix of log P(x_p | theta)
  m <- apply(Lp, 1, max); sum(m + log(exp(Lp - m) %*% w))
}
# M1: RSM on full 0-6 support
b <- setNames(m1$rater$b, as.character(m1$rater$rater))[raters]; tau <- as.numeric(m1$tau.item[1, ])
ll_m1 <- function(z) { Lp <- matrix(0, N, length(z)); k <- 0:6
  for (j in seq_len(J)) { e <- outer(z, k) - matrix(k * b[j] + c(0, tau), length(z), K, byrow = TRUE); lp <- e - log(rowSums(exp(e)))
    obs <- !is.na(wide[, j]); Lp[obs, ] <- Lp[obs, ] + t(lp[, wide[obs, j] + 1L, drop = FALSE]) }
  Lp }
# NOTE: sirt's tau parametrisation: check that c(0, tau) cumulative convention reproduces deviance
cat("M1 dense-grid logLik (independent):", dense_ll(ll_m1, m1$sigma^2), " | sirt:", as.numeric(logLik(m1)), "\n")
ll_mirt <- function(mod) function(z) { Lp <- matrix(0, N, length(z)); dat <- extract.mirt(mod, "data"); mins <- extract.mirt(mod, "mins")
  for (j in seq_len(J)) { lp <- log(probtrace(extract.item(mod, j), matrix(z))); obs <- !is.na(dat[, j])
    Lp[obs, ] <- Lp[obs, ] + t(lp[, dat[obs, j] - mins[j] + 1L, drop = FALSE]) }
  Lp }
for (nm in c("m2", "m3", "grm")) { mod <- get(nm); s2 <- as.numeric(coef(mod, simplify = TRUE)$cov)
  cat(sprintf("%s: mirt logLik %.4f | dense-grid independent %.4f | latent var %.5f | nest %d | converged %s iter %d\n", nm,
              extract.mirt(mod, "logLik"), dense_ll(ll_mirt(mod), s2), s2, extract.mirt(mod, "nest"), extract.mirt(mod, "converged"), extract.mirt(mod, "iterations"))) }
cat("\n== free parameters (mirt)\n")
for (nm in c("m2", "m3", "grm")) { sv <- mod2values(get(nm)); cat(nm, ": free by name:"); print(table(sv$name[sv$est])) }
cat("m3 slopes range:", range(mod2values(m3)$value[mod2values(m3)$name == "a1"]), "\n")
