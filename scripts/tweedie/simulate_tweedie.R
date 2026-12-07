################################################################################
# Proposition 2:
#                         D
#     we have   a X_a  ----------->  PTS_alpha(q, eta)
#                        a --> 0+
#
#     a > 0,  X_a ~ DTS_alpha(q_{1/a}, a^{-alpha} eta),  q_{1/a}(x) = q(a x).
#
# Tweedie case: q(x) = exp(-x / ell), so X_a is Poisson-Tweedie with
# tempering q(a x) = exp(-(a / ell) x). After symmetrisation the limit is the
# classical tempered stable law CTS(alpha, c, ell) of SymTS, whose Levy
# measure on (0, inf) is c ell^alpha e^{-x/ell} x^{-1-alpha} dx, so
# eta = c ell^alpha (see cts_dts_params()).
#
# For each (alpha, a) and each replicate: draw 10000 values of X_a with
# DTS::rdts ("poisson-tweedie" with tp = a / ell), scale them by a, and take
# the difference of the two halves, giving 5000 draws that approximate
# CTS(alpha, c, ell).
#
# Output, output/simulations/simulatedDataTweedie.RData:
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
c_ts   <- 1        # CTS parameters of the limit
ell    <- 0.5
n_rep  <- 100      # replicates per (alpha, a)
n_dts  <- 10000    # DTS draws per replicate -> n_dts / 2 symmetric draws

grid <- expand.grid(a = as, alpha = alphas)    # row p <-> All_sim[[p]]

All_sim <- vector("list", nrow(grid))

t1 <- proc.time()
for (p in seq_len(nrow(grid))) {
  alpha <- grid$alpha[p]
  a     <- grid$a[p]
  par   <- cts_dts_params(alpha, ell, c_ts, a)

  All_sim[[p]] <- lapply(seq_len(n_rep), function(k) {
    x <- rdts(n_dts, alpha, par$eta, par$tp, par$tf)    # X_a, from the DTS package
    symmetrize(a * x)
  })
  message(sprintf("alpha = %s, a = %s done (%.0f s elapsed)",
                  alpha, fmt_num(a), (proc.time() - t1)[["elapsed"]]))
}

save(All_sim, grid, file = sim_path("simulatedDataTweedie.RData"))
