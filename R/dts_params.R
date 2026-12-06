################################################################################
# Proposition 2: if X_a ~ DTS_alpha(q(a .), a^{-alpha} eta), then
#
#     a X_a  ->  TS_alpha(q, eta)    as a -> 0+.
#
# The DTS package simulates X_a (DTS::rdts) and gives its exact pmf
# (DTS::ddts). The scale a enters through the tempering parameters: rescaling
# the draws of an unscaled X by a does not converge to the limit. The functions
# below give the DTS arguments for each family. Use them as
#
#     par <- cts_dts_params(alpha, ell, c, a)
#     x   <- rdts(n, alpha, par$eta, par$tp, par$tf)
#     z   <- symmetrize(a * x)      # compare with the symmetric limit law
################################################################################

# Exponential (Poisson-Tweedie) tempering, limit SymTS's CTS(alpha, c, ell).
# The CTS Levy measure on (0, inf) is c ell^alpha e^{-x/ell} x^{-1-alpha} dx,
# so q(x) = exp(-x / ell) and eta = c ell^alpha. DTS's "poisson-tweedie"
# tempering is q(x) = exp(-tp x), so q(a x) is tp = a / ell.
cts_dts_params <- function(alpha, ell, c, a) {
  list(tf = "poisson-tweedie", tp = a / ell, eta = c * ell^alpha * a^(-alpha))
}

# Beta-prime tempering, limit SymTS's PowTS(alpha, c, ell). PowTS has
# Rosinski measure
#     R(dx) = c (alpha+ell+1)(alpha+ell) (1+|x|)^{-2-alpha-ell} dx,
# which gives the Levy density eta q(x) x^{-1-alpha} on (0, inf) with
#     q(x) = E[exp(-x S)],  S ~ BetaPrime(rho, beta),
#     beta = alpha + 1,  rho = ell + 1,  eta = c (alpha+ell+1)(alpha+ell) B(rho, beta).
# DTS's "beta-prime-tempering" takes tp = c(beta, rho, scale) with tempering
# q(scale x), so q(a x) is scale = a (needs DTS >= 0.2.0).
power_ts_dts_params <- function(alpha, ell, c, a) {
  beta <- alpha + 1
  rho  <- ell + 1
  list(tf = "beta-prime-tempering", tp = c(beta, rho, a),
       eta = c * (alpha + ell + 1) * (alpha + ell) * base::beta(rho, beta) * a^(-alpha),
       beta = beta, rho = rho)
}

# Difference of the two halves of x: turns 2m i.i.d. draws of a positive
# variable X into m draws of its symmetrisation X - X'.
symmetrize <- function(x) {
  m <- length(x) %/% 2
  x[seq_len(m)] - x[m + seq_len(m)]
}
