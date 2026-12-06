################################################################################
# Exploratory checks for the power tempering case (see
# "Estimating Power Tempering Distribution/PowerTemperingSimulation.R").
#
#   1. One replicate of a X_a for alpha = 0.75, a = 1e-4: its density against
#      the limit PowTS(alpha, c = 1, ell = 1).
#   2. Sampler check: the empirical pmf of X ~ DTS_alpha(q(s0 .), eta) from
#      DTS::rdts against the exact pmf from DTS::ddts, with the same s0 in
#      both. (The old version compared draws made with q(1e-4 x) to the pmf
#      for q(x).) This check needs a moderate s0: for a = 1e-4, eta * l_plus
#      is about 5000, p_0 underflows and the exact pmf is all zeros.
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
ell  <- 1
c_ts <- 1

################################################################################
# 1. Density of a X_a against the limit

alpha <- 0.75
a     <- 0.0001
par   <- power_ts_dts_params(alpha, ell, c_ts, a)

PTS_estimation <- symmetrize(a * rdts(10000, alpha, par$eta, par$tp, par$tf))

x1 <- seq(-5, 5, by = 0.01)
plot(density(PTS_estimation), xlim = c(-5, 5), ylim = c(0, 0.5),
     main = sprintf("alpha = %s, a = %s", alpha, fmt_num(a)))
lines(x1, dPowTS(x1, alpha = alpha, c = c_ts, ell = ell), col = "red")

################################################################################
# 2. Empirical pmf of the DTS draws against the exact pmf (same s0)

s0  <- 0.5
par <- power_ts_dts_params(alpha, ell, c_ts, s0)
draws <- rdts(1e5, alpha, par$eta, par$tp, par$tf)

k_max     <- 30
empirical <- tabulate(draws + 1, k_max + 1) / length(draws)
exact     <- ddts(0:k_max, alpha, par$eta, par$tp, par$tf)

plot(0:k_max, empirical, xlab = "k", ylab = "P(X = k)",
     main = sprintf("DTS pmf, alpha = %s, s0 = %s", alpha, s0))
points(0:k_max, exact, col = "red", pch = 3)
legend("topright", c("simulated", "exact"), col = c("black", "red"), pch = c(1, 3))
