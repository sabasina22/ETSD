# ETSD

Simulation code for Proposition 2: if X_a ~ DTS_α(q(a·), a^{-α} η), then
a X_a → PTS_α(q, η) as a → 0⁺. Each experiment simulates X_a with the
[`DTS`](https://github.com/sabasina22/DTS) package (`rdts`) and scales it by a.
It then takes differences of independent copies and compares the result with
the symmetric limit law from the [`SymTS`](https://cran.r-project.org/package=SymTS) package.
The scale a goes into the tempering parameters (`tp`), not only into the
final multiplication: see `R/dts_params.R`.

| Folder | Tempering q(x) | Discrete X_a | Limit |
|---|---|---|---|
| `Estimating Tweedie distribution/` | e^{-x/ℓ} | Poisson-Tweedie | classical TS, `dCTS(alpha, c = 1, ell = 0.5)` |
| `Estimating Power Tempering Distribution/` | Laplace transform of BetaPrime(ℓ+1, α+1) | beta-prime tempered DTS | power TS, `dPowTS(alpha, c = 1, ell = 1)` |

The grid is α ∈ {0.25, 0.5, 0.75} and a ∈ {0.5, 0.1, 0.01, 0.0001}. Each
setting has 100 replicates of 5000 draws.

## Layout

- `R/`: shared code, loaded by every script through `R/setup.R`
  - `dts_params.R`: the `rdts` arguments (`tf`, `tp`, `eta`) of X_a for each family, and `symmetrize()`
  - `beta_prime_clt.R`: the normal (CLT) shortcut for beta-prime draws with a tiny scale
  - `limit_law.R`: tabulated CDF, quantile function and sampler of the limit law, about 1e-8 from SymTS (whose functions would make the tests take hours)
  - `plots.R`, `gof.R`: comparison figures and KS / Cramér–von Mises tests
- `*Simulation*.R`: simulate and save `All_sim` (`All_sim[[p]][[k]]` is replicate k of grid row p, with a varying fastest)
- `*Tests.R`, `TestCLT.R`: figures and goodness-of-fit tables from the saved simulations
- `Tweedie_probabilities.R`: checks `rdts` draws against the exact pmf `ddts`, and shows which algorithm `rdts` uses
- `Other/`: exploratory scripts

## Running

Install the packages once. ETSD needs DTS 0.2.0 or later (beta-prime
tempering with a scale), installed from its repository:

```r
install.packages(c("ggplot2", "SymTS", "goftest", "expint", "Rcpp"))
```

```sh
R CMD INSTALL path/to/DTS
```

Run scripts with the working directory set to the repository, or to any folder
inside it. Run the simulation script before its test script:

```sh
Rscript "Estimating Power Tempering Distribution/PowerTemperingSimulation.R"
Rscript "Estimating Power Tempering Distribution/PowerTemperingTests.R"
```

Data goes to `data/` and figures to `figures/`. Both folders are git-ignored.
To use other folders, set these in `~/.Renviron`:

```
ETSD_DATA_DIR="~/path/to/data"
ETSD_FIG_DIR="~/path/to/Thesis_Final/pictures"
```

The test scripts read `simulatedDataPower.RData` / `simulatedDataTweedie.RData`.
To redo the figures from the original thesis run, point `sim_file` in
`PowerTemperingTests.R` to `simulatedall.Rdata`, which has the same layout.
