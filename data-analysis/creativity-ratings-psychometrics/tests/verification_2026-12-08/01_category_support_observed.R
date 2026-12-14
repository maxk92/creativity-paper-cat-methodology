source("R/jrt_functions.R")
wide_df <- read_csv(file.path(DIRS$data, "ratings_wide.csv"), show_col_types = FALSE, col_types = cols(product_id = "c", .default = "i"))
wide <- as.matrix(wide_df[, -1]); rownames(wide) <- wide_df$product_id
mod <- readRDS(file.path(DIRS$models, "grm.rds"))
raters <- colnames(wide); J <- length(raters)
cat("== model data vs input matrix\n")
md <- extract.mirt(mod, "data")
cat("identical(model data, wide):", isTRUE(all.equal(unname(md), unname(wide))), " dim", dim(md), "\n")
cat("mins:", extract.mirt(mod, "mins"), "\n")
cat("K:", extract.mirt(mod, "K"), "\n")
# original -> internal map per rater
maps <- lapply(raters, function(r) sort(unique(na.omit(wide[, r]))))
names(maps) <- raters
gap <- raters[vapply(maps, function(u) length(u) < 7, logical(1))]
cat("raters with <7 categories:", gap, "\n")
for (r in gap) cat(r, ": observed 0-6 codes:", maps[[r]], " K=", extract.mirt(mod, "K")[match(r, raters)], "\n")
# What does simdata produce?
set.seed(1)
th <- matrix(rnorm(20000))
sim <- simdata(model = mod, Theta = th)
cat("\n== simdata value sets for gap raters (vs observed codes)\n")
for (r in gap) cat(r, ": sim values:", sort(unique(sim[, r])), " | observed:", maps[[r]], "\n")
cat("all raters: sim value set == observed set:", all(vapply(raters, function(r) identical(as.integer(sort(unique(sim[, r]))), as.integer(maps[[r]])), logical(1))), "\n")
# simulated frequencies vs probtrace for R27
for (r in c("R27", gap[1])) {
  j <- match(r, raters)
  P <- probtrace(extract.item(mod, j), th)
  cat(r, " expected category shares (probtrace cols):", round(colMeans(P), 4), "\n")
  cat(r, " simulated shares by value            :", round(as.numeric(table(factor(sim[, r], levels = maps[[r]]))) / nrow(sim), 4), " values", maps[[r]], "\n")
}
# fscores(response.pattern) on observed matrix vs fscores(mod)
cat("\n== fscores(mod) vs fscores(response.pattern = wide) [original codes]\n")
fs <- eap_scores(mod)
fp <- fscores(mod, response.pattern = wide, method = "EAP", append_response.pattern = FALSE, verbose = FALSE)
cat("max |EAP diff|:", max(abs(fs[, "F1"] - fp[, "F1"])), " max |PSD diff|:", max(abs(fs[, "SE_F1"] - fp[, "SE_F1"])), "\n")
# manual EAP with 61 quadpoints on [-6, 6] using probtrace and the explicit map
quad <- seq(-6, 6, length.out = 61); w <- dnorm(quad); w <- w / sum(w)
L <- matrix(1, nrow(wide), length(quad))
for (j in seq_len(J)) {
  P <- probtrace(extract.item(mod, j), matrix(quad))   # quad x Kj
  idx <- match(wide[, j], maps[[j]])                    # original -> internal position
  obs <- !is.na(idx)
  L[obs, ] <- L[obs, ] * t(P[, idx[obs], drop = FALSE])
}
post <- sweep(L, 2, w, "*"); post <- post / rowSums(post)
eap_m <- as.vector(post %*% quad); psd_m <- sqrt(as.vector(post %*% quad^2) - eap_m^2)
cat("manual (explicit map, 61 pts on [-6,6]) vs fscores(mod): max |EAP diff|", max(abs(eap_m - fs[, "F1"])), " max |PSD diff|", max(abs(psd_m - fs[, "SE_F1"])), "\n")
# What if patterns were wrongly given in compressed codes? (shows the check has power)
wide_c <- wide; for (j in seq_len(J)) wide_c[, j] <- match(wide[, j], maps[[j]]) - 1L
bad <- tryCatch(fscores(mod, response.pattern = wide_c, method = "EAP", append_response.pattern = FALSE, verbose = FALSE), error = function(e) e)
if (inherits(bad, "error")) cat("compressed codes -> error:", conditionMessage(bad), "\n") else
  cat("compressed-code patterns: max |EAP diff| vs correct:", max(abs(bad[, "F1"] - fs[, "F1"]), na.rm = TRUE), " n NA:", sum(is.na(bad[, "F1"])), "\n")
# monotonicity: single-rating score increases with category for every rater
mono <- vapply(seq_len(J), function(j) { pat <- matrix(NA_integer_, length(maps[[j]]), J, dimnames = list(NULL, raters)); pat[, j] <- maps[[j]]
  all(diff(fscores(mod, response.pattern = pat, method = "EAP", append_response.pattern = FALSE, verbose = FALSE)[, "F1"]) > 0) }, logical(1))
cat("single-rating EAP strictly increasing in category for all raters:", all(mono), "\n")
# scoring defaults
cat("\n== fscores defaults: quadpts / theta_lim\n"); print(formals(fscores)[c("quadpts", "theta_lim")])
cat("latent cov:", as.numeric(coef(mod, simplify = TRUE)$cov), " mean:", coef(mod, simplify = TRUE)$means, "\n")
cat("nest:", extract.mirt(mod, "nest"), " sum(K-1)+J:", sum(extract.mirt(mod, "K") - 1) + J, "\n")
