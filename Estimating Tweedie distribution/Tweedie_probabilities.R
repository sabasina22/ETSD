################################################################################
# Checks of the Poisson-Tweedie draws of SimulationTweedie.R, per (alpha, a):
#   jumps     : expected number of jumps per draw of X_a, eta * l_plus
#   algorithm : how DTS::rdts draws Lambda, F1 or F2, whichever accepts more
#               often (the same choice as sample_lambdas() in DTS's src/dts.cpp)
#   p_accept  : acceptance probability of that algorithm
#   chisq_p   : chi-square p-value of fresh draws of X_a from DTS::rdts against
#               the exact pmf from DTS::ddts; across settings these should look
#               like Uniform(0, 1) values
# The pmf is used up to k_max, with larger values pooled into one cell. It
# cannot be computed when eta * l_plus > 700 (P(X = 0) underflows), so
# chisq_p is NA there.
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

alphas  <- c(0.25, 0.5, 0.75)    # as in SimulationTweedie.R
as      <- c(0.5, 0.1, 0.01, 0.0001)
c_ts    <- 1
ell     <- 0.5
n_check <- 1e5                   # draws per chi-square test
k_max   <- 5000

grid <- expand.grid(a = as, alpha = alphas)

# l_plus and the F1 / F2 acceptance probabilities for q(x) = exp(-b x), c = 1.
tweedie_sampler <- function(alpha, b) {
  l_plus <- gamma(1 - alpha) / alpha * ((b + 1)^alpha - b^alpha)
  f1 <- l_plus * alpha * (1 - alpha)
  f2 <- b * ((1 + 1 / b)^alpha - 1) / alpha
  list(l_plus = l_plus, algorithm = if (f1 < f2) "F2" else "F1", p_accept = max(f1, f2))
}

# Chi-square test of the draws x against the pmf p of 0, ..., K (values above
# K pooled). Adjacent cells are merged until each expects at least 20 draws.
chisq_pmf <- function(x, p) {
  K <- length(p) - 1
  o <- c(tabulate(x + 1, K + 1), sum(x > K))
  e <- length(x) * c(p, max(0, 1 - sum(p)))
  cell <- integer(length(e))
  id <- 1
  acc <- 0
  for (i in seq_along(e)) {
    cell[i] <- id
    acc <- acc + e[i]
    if (acc >= 20) { id <- id + 1; acc <- 0 }
  }
  if (acc > 0 && id > 1) cell[cell == id] <- id - 1    # short last cell joins the previous one
  O <- tapply(o, cell, sum)
  E <- tapply(e, cell, sum)
  pchisq(sum((O - E)^2 / E), length(E) - 1, lower.tail = FALSE)
}

checks <- do.call(rbind, lapply(seq_len(nrow(grid)), function(p) {
  alpha <- grid$alpha[p]
  a     <- grid$a[p]
  par   <- cts_dts_params(alpha, ell, c_ts, a)
  smp   <- tweedie_sampler(alpha, par$tp)
  jumps <- par$eta * smp$l_plus

  chisq_p <- NA_real_
  if (jumps <= 700) {
    x <- rdts(n_check, alpha, par$eta, par$tp, par$tf)
    K <- min(k_max, max(x))
    chisq_p <- chisq_pmf(x, ddts(0:K, alpha, par$eta, par$tp, par$tf))
  }
  data.frame(alpha, a, jumps, algorithm = smp$algorithm, p_accept = smp$p_accept, chisq_p)
}))

print(checks, digits = 3)
