################################################################################
# Fast CDF, quantile function and sampler for a symmetric limit law.
#
# SymTS computes the CDF by numerical integration, the quantile function by
# root finding on the CDF, and draws samples with quantile(runif(n)). For the
# power TS law this costs about 2.5 ms per CDF value and 0.2 s per quantile.
# One 5000-point QQ layer then takes about 17 minutes, and the KS and CvM
# tests for 100 replicates take about 8 hours.
#
# tabulate_symmetric_law() evaluates the exact CDF once, at knots
# x = sinh(u) with u equally spaced on [0, asinh(x_max)]. The knots are about
# 0.005 apart near 0 and spaced geometrically in the tails. It then
# interpolates F against u, and u against F for the quantiles, with monotone
# cubic splines. Outside the table it calls the exact functions. Against
# pPowTS and pCTS the interpolation error is at most about 2e-8, far below
# the KS resolution 1/n.
################################################################################

#   cdf, quantile : exact CDF and quantile function of a law symmetric about 0
#   x_max         : the table covers [-x_max, x_max], and at least the
#                   quantiles for p in [1 - p_max, p_max]
# Returns list(p, q, r): the CDF, the quantile function and a sampler.
tabulate_symmetric_law <- function(cdf, quantile, x_max, p_max = 1 - 1e-6,
                                   n_knots = 2000) {
  force(cdf)
  force(quantile)
  x_max <- max(x_max, quantile(p_max))
  u <- seq(0, asinh(x_max), length.out = n_knots)
  F <- cdf(sinh(u))
  F[1] <- 0.5                          # symmetry about 0
  # Far in the tails the numerical CDF can leave [0.5, 1] or dip slightly
  # (pPowTS exceeds 1 by about 1e-10 beyond x = 1e4); keep it monotone.
  F <- cummax(pmin(pmax(F, 0.5), 1))
  F_of_u <- splinefun(u, F, method = "monoH.FC")
  inc    <- c(TRUE, diff(F) > 0)       # the inverse needs F strictly increasing
  u_of_F <- splinefun(F[inc], u[inc], method = "monoH.FC")
  F_top  <- max(F[inc])

  p <- function(q) {
    out <- numeric(length(q))
    tab <- abs(q) <= x_max
    G   <- F_of_u(asinh(abs(q[tab])))
    out[tab] <- ifelse(q[tab] >= 0, G, 1 - G)
    if (any(!tab)) out[!tab] <- cdf(q[!tab])
    out
  }
  q <- function(prob) {
    out <- numeric(length(prob))
    r   <- pmax(prob, 1 - prob)
    tab <- r <= F_top
    x   <- sinh(u_of_F(r[tab]))
    out[tab] <- ifelse(prob[tab] >= 0.5, x, -x)
    if (any(!tab)) out[!tab] <- quantile(prob[!tab])
    out
  }
  r <- function(n) q(runif(n))

  list(p = p, q = q, r = r)
}
