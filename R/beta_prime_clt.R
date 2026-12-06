################################################################################
# Normal (CLT) shortcut for beta-prime tempered DTS draws with a tiny scale s0,
# where a draw is the sum of thousands of jumps and DTS::rdts is slow.
#
# X ~ DTS_alpha(q(s0 .), eta) is compound Poisson: X = Y_1 + ... + Y_N with
# N ~ Poisson(eta l_plus). Given N, X is replaced by Normal(N m, N sigma^2),
# where m and sigma^2 are the mean and variance of one jump Y. With
# q(x) = E[exp(-x S)], S ~ BetaPrime(rho, beta), these have closed forms:
#     l_plus = Gamma(1 - alpha) / alpha * E[(1 + s0 S)^alpha - (s0 S)^alpha],
#     E[Y]   = mu_1 / l_plus,        E[Y^2] = (mu_1 + mu_2) / l_plus,
#     mu_k   = Gamma(k - alpha) s0^{alpha-k} E[S^{alpha-k}],
#     E[S^m] = B(rho + m, beta - m) / B(rho, beta).
################################################################################

# E[g(S)] for S ~ BetaPrime(rho, beta), via T = S / (1 + S) ~ Beta(rho, beta).
betaprime_expect <- function(g, rho, beta) {
  integrate(function(t) g(t / (1 - t)) * dbeta(t, rho, beta), 0, 1,
            rel.tol = 1e-10, abs.tol = 0, subdivisions = 1000L)$value
}

# l_plus = int_0^inf (1 - e^{-x}) q(s0 x) x^{-1-alpha} dx, closed form when s0 = 1.
beta_prime_l_plus <- function(alpha, beta, rho, s0 = 1) {
  if (s0 == 1) {
    return(gamma(1 - alpha) / alpha *
             (exp(lbeta(rho, beta - alpha) - lbeta(rho, beta)) -
                exp(lbeta(alpha + rho, beta - alpha) - lbeta(rho, beta))))
  }
  gamma(1 - alpha) / alpha *
    betaprime_expect(function(s) (1 + s0 * s)^alpha - (s0 * s)^alpha, rho, beta)
}

# n0 approximate draws of X ~ DTS_alpha(q(s0 .), eta0). The arguments follow
# the original BetaPrimeTemperingSimCLT.R; c_q is unused. mu_2 is finite only
# when rho0 > 2 - alpha0.
BetaPrimeTempering_SimCLT <- function(alpha0, beta0, rho0, eta0, c_q, s0, n0) {
  stopifnot(beta0 > alpha0, rho0 > 2 - alpha0)
  l_plus <- beta_prime_l_plus(alpha0, beta0, rho0, s0)
  mu_k <- function(k) {
    gamma(k - alpha0) * s0^(alpha0 - k) *
      exp(lbeta(rho0 + alpha0 - k, beta0 - alpha0 + k) - lbeta(rho0, beta0))
  }
  m     <- mu_k(1) / l_plus
  sigma <- sqrt((mu_k(1) + mu_k(2)) / l_plus - m^2)

  N <- rpois(n0, eta0 * l_plus)
  rnorm(n0) * sigma * sqrt(N) + m * N
}
