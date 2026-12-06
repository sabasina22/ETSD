################################################################################
# Earlier version of the power tempering experiment (see
# "Estimating Power Tempering Distribution/PowerTemperingSimulation.R"),
# with smaller scales a = 1e-3, 1e-4, 1e-5 and one replicate per setting.
#
# Result: DTS_sim, a 5000 x 9 matrix; column k holds the symmetrised draws of
# a X_a for the k-th (alpha, a) pair, with a varying fastest.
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

set.seed(2023)

x1 <- seq(-5, 5, by = 0.01)
plot(x1, dPowTS(x1, alpha = 0.5, c = 1, ell = 1, mu = 0), col = "red", type = "l")

alphas <- c(0.25, 0.50, 0.75)
as     <- c(0.001, 0.0001, 0.00001)
c_ts   <- 1
ell    <- 1

grid    <- expand.grid(a = as, alpha = alphas)
DTS_sim <- matrix(NA_real_, 5000, nrow(grid))

for (k in seq_len(nrow(grid))) {
  alpha <- grid$alpha[k]
  a     <- grid$a[k]
  par   <- power_ts_dts_params(alpha, ell, c_ts, a)
  # rdts keeps all jumps of one call in memory (16 bytes each). At alpha = 0.75,
  # a = 1e-5 a draw has ~3e4 jumps, so 10000 draws at once would need ~4 GB;
  # 1000 at a time need ~0.4 GB.
  x <- unlist(lapply(1:10, function(i) rdts(1000, alpha, par$eta, par$tp, par$tf)))
  DTS_sim[, k] <- symmetrize(a * x)
  message(sprintf("%d / %d done", k, nrow(grid)))
}
