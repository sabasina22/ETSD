################################################################################
# Goodness-of-fit tests of the scaled DTS samples against the limiting law.
################################################################################

# KS and Cramer-von Mises p-values for every replicate.
#   sims : list of numeric vectors (the replicates)
#   cdf  : function(q) returning the limiting CDF
# Returns a matrix with columns KS and CvM and one row per replicate.
# ks.test warns about ties for the coarse lattices (a = 0.5 has step 0.5);
# those p-values are approximate, and they are essentially 0 anyway.
gof_pvalues <- function(sims, cdf) {
  t(vapply(sims, function(s) c(
    KS  = suppressWarnings(ks.test(s, cdf)$p.value),
    CvM = goftest::cvm.test(s, null = cdf)$p.value
  ), numeric(2)))
}

# One row per (alpha, a): mean p-values, as in the thesis tables, and the
# share of replicates rejected at `level`. Under the limit law the p-values
# are Uniform(0, 1), so the means should be near 0.5 and the rejection rates
# near `level`.
gof_summary <- function(grid, pvals, level = 0.05) {
  data.frame(
    alpha      = grid$alpha,
    a          = grid$a,
    mean_p_KS  = vapply(pvals, function(p) mean(p[, "KS"]), numeric(1)),
    mean_p_CvM = vapply(pvals, function(p) mean(p[, "CvM"]), numeric(1)),
    reject_KS  = vapply(pvals, function(p) mean(p[, "KS"] < level), numeric(1)),
    reject_CvM = vapply(pvals, function(p) mean(p[, "CvM"] < level), numeric(1))
  )
}
