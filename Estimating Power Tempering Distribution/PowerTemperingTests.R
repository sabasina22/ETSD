################################################################################
# Power tempering: compare the scaled DTS samples a X_a (beta-prime tempering)
# with their limit, the symmetric power tempered stable law PowTS(alpha, c, ell)
# of SymTS.
#   * density plots and QQ plots, one replicate per a
#   * Kolmogorov-Smirnov and Cramer-von Mises tests on every replicate
#
# Input:  All_sim from PowerTemperingSimulation.R
# Output: pdf_power_alpha*.png and qq_power_alpha*.png in fig_dir,
#         testDataPower.RData (p-values and summary table) in data_dir
################################################################################

## Find the repository root (the folder holding R/setup.R) and load the shared
## code. Works when R's working directory is the repo or any folder inside it.
etsd_root <- local({
  d <- normalizePath(getwd())
  while (!file.exists(file.path(d, "R", "setup.R"))) {
    if (dirname(d) == d) stop("Set the working directory to the ETSD repository.")
    d <- dirname(d)
  }
  d
})
source(file.path(etsd_root, "R", "setup.R"))
library(SymTS)
library(goftest)

set.seed(2023)    # for the reference sample drawn from the limit law

# The thesis run is stored as "simulatedall.Rdata" (same layout and grid).
sim_file <- data_path("simulatedDataPower.RData")
All_sim  <- local({ load(sim_file); All_sim })

alphas <- c(0.25, 0.5, 0.75)
as     <- c(0.5, 0.1, 0.01, 0.0001)
c_ts   <- 1
ell    <- 1
grid   <- expand.grid(a = as, alpha = alphas)    # row p <-> All_sim[[p]]
stopifnot(length(All_sim) == nrow(grid))

plot_rep <- 1    # replicate shown in the plots, the same one for every a

# Per alpha: bandwidth multipliers for the densities (a = 0.5, 0.1, 0.01, 0.0001)
# and the half-length of the y = x line in the QQ plot.
adjust  <- list("0.25" = c(1, 1, 1.1, 0.9), "0.5" = c(1.5, 1, 1, 1.1), "0.75" = c(2, 2, 1.1, 1.2))
qq_diag <- c("0.25" = 50, "0.5" = 70, "0.75" = 50)

# The limit law for each alpha, tabulated once (R/limit_law.R): calling the
# SymTS CDF and quantile function directly would make the QQ plots and the
# tests take hours. The table agrees with them to about 1e-8.
limit_law <- lapply(setNames(alphas, alphas), function(alpha) {
  tabulate_symmetric_law(
    cdf      = function(q) pPowTS(q, alpha = alpha, c = c_ts, ell = ell),
    quantile = function(p) qPowTS(p, alpha = alpha, c = c_ts, ell = ell),
    x_max    = max(abs(unlist(All_sim[grid$alpha == alpha]))))
})

################################################################################
# Density and QQ plots

family <- "Beta-Prime-Tempering"
x <- seq(-10, 10, by = 0.01)
pdf_power <- list()
qq_power  <- list()

for (alpha in alphas) {
  rows    <- which(grid$alpha == alpha)
  samples <- lapply(All_sim[rows], `[[`, plot_rep)
  labels  <- approx_label(family, grid$a[rows])
  lim_lab <- limit_label("Power-Tempering", alpha)
  key     <- as.character(alpha)

  pdf_power[[key]] <- plot_density_comparison(
    x, dPowTS(x, alpha = alpha, c = c_ts, ell = ell), lim_lab, samples, labels,
    adjust = adjust[[key]], xlim = c(-10, 10))
  save_fig(pdf_power[[key]], sprintf("pdf_power_alpha%s.png", alpha_tag(alpha)))

  qq_power[[key]] <- plot_qq_comparison(
    samples, labels, limit_law[[key]]$q,
    limit_sample = limit_law[[key]]$r(5000),
    limit_lab = lim_lab, diag = qq_diag[[key]])
  save_fig(qq_power[[key]], sprintf("qq_power_alpha%s.png", alpha_tag(alpha)))
}

################################################################################
# Kolmogorov-Smirnov and Cramer-von Mises tests, every replicate

pvals <- lapply(seq_len(nrow(grid)), function(p) gof_pvalues(All_sim[[p]], limit_law[[as.character(grid$alpha[p])]]$p))

result <- gof_summary(grid, pvals)
print(result, digits = 4)

save(pvals, result, grid, sim_file, file = data_path("testDataPower.RData"))
