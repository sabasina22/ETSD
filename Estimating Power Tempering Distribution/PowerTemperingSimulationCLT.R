################################################################################
# Proposition 2, power tempering case, with the CLT shortcut.
# (See PowerTemperingSimulation.R for the setting.)
#
# For very small a, X_a is a sum of thousands of jumps per draw. Here that sum
# is replaced by its normal approximation (BetaPrimeTempering_SimCLT), so the
# jumps never have to be simulated one by one.
#
# Output, data_dir/simulatedDataPower75_CLT.RData:
#   All_sim_CLT[[1]][[k]] : replicate k (5000 symmetric draws)
#   alpha, a, ell, c_ts   : the settings used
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

set.seed(2023)

alpha <- 0.75
a     <- 0.00001
c_ts  <- 1
ell   <- 5          # needs rho = ell + 1 > 2 - alpha for a finite variance
n_rep <- 1
n_dts <- 10000

par <- power_ts_dts_params(alpha, ell, c_ts, a)

t1 <- proc.time()
All_sim_CLT <- list(lapply(seq_len(n_rep), function(k) {
  out <- BetaPrimeTempering_SimCLT(alpha, par$beta, par$rho, par$eta,
                                   c_q = 1, s0 = a, n0 = n_dts)
  symmetrize(a * out)
}))
t2 <- proc.time()

save(All_sim_CLT, alpha, a, ell, c_ts,
     file = data_path("simulatedDataPower75_CLT.RData"))
