################################################################################
# Proposition 2:
#                         D
#     we have   a X_a  ----------->  PTS_alpha(q, eta)
#                        a --> 0+
#
#     a > 0,  X_a ~ DTS_alpha(q_{1/a}, a^{-alpha} eta),  q_{1/a}(x) = q(a x).
#
# Power tempering case. q is the beta-prime tempering function
#                   1
#     q(x) = ------------ int_0^inf e^{-x s} s^{rho-1} (1+s)^{-beta-rho} ds,
#             B(rho, beta)
#
# with beta > alpha and rho > 0. After symmetrisation the limit is the power
# tempered stable law PowTS(alpha, c, ell) of SymTS, whose Rosinski measure is
#     R(dx) = c (alpha+ell+1)(alpha+ell) (1+|x|)^{-2-alpha-ell} dx.
# The matching DTS parameters are beta = alpha + 1, rho = ell + 1 and
# eta = c (alpha+ell+1)(alpha+ell) B(rho, beta)  (see power_ts_dts_params()).
#
# For each (alpha, a) and each replicate: draw 10000 values of X_a with
# DTS::rdts ("beta-prime-tempering" with scale a), scale them by a, and take
# the difference of the two halves, giving 5000 draws that approximate
# PowTS(alpha, c, ell).
#
# Run time: about 15 s per replicate for alpha = 0.75, a = 1e-4 (~5e7 jumps);
# every other setting is much faster.
#
# Output, output/simulations/simulatedDataPower.RData:
#   All_sim[[p]][[k]] : replicate k for row p of `grid` (a varies fastest)
#   grid              : alpha and a of each p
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

alphas <- c(0.25, 0.5, 0.75)
as     <- c(0.5, 0.1, 0.01, 0.0001)
c_ts   <- 1        # PowTS parameters of the limit
ell    <- 1
n_rep  <- 100      # replicates per (alpha, a)
n_dts  <- 10000    # DTS draws per replicate -> n_dts / 2 symmetric draws

grid <- expand.grid(a = as, alpha = alphas)    # row p <-> All_sim[[p]]

All_sim <- vector("list", nrow(grid))

t1 <- proc.time()
for (p in seq_len(nrow(grid))) {
  alpha <- grid$alpha[p]
  a     <- grid$a[p]
  par   <- power_ts_dts_params(alpha, ell, c_ts, a)

  All_sim[[p]] <- lapply(seq_len(n_rep), function(k) {
    x <- rdts(n_dts, alpha, par$eta, par$tp, par$tf)    # X_a, from the DTS package
    symmetrize(a * x)
  })
  message(sprintf("alpha = %s, a = %s done (%.0f s elapsed)",
                  alpha, fmt_num(a), (proc.time() - t1)[["elapsed"]]))
}

save(All_sim, grid, file = sim_path("simulatedDataPower.RData"))
