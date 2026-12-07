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
| `scripts/tweedie/` | e^{-x/ℓ} | Poisson-Tweedie | classical TS, `dCTS(alpha, c = 1, ell = 0.5)` |
| `scripts/power_tempering/` | Laplace transform of BetaPrime(ℓ+1, α+1) | beta-prime tempered DTS | power TS, `dPowTS(alpha, c = 1, ell = 1)` |

The grid is α ∈ {0.25, 0.5, 0.75} and a ∈ {0.5, 0.1, 0.01, 0.0001}. Each
setting has 100 replicates of 5000 draws.

## Layout

- `R/`: shared code, loaded by every script through `R/setup.R`
  - `dts_params.R`: the `rdts` arguments (`tf`, `tp`, `eta`) of X_a for each family, and `symmetrize()`
  - `beta_prime_clt.R`: the normal (CLT) shortcut for beta-prime draws with a tiny scale
  - `limit_law.R`: tabulated CDF, quantile function and sampler of the limit law, about 1e-8 from SymTS (whose functions would make the tests take hours)
  - `plots.R`, `gof.R`: comparison figures and KS / Cramér–von Mises tests
- `scripts/`: one folder per family, plus exploratory scripts
  - `tweedie/`
    - `simulate_tweedie.R`: simulate and save `All_sim` (`All_sim[[p]][[k]]` is replicate k of grid row p, with a varying fastest)
    - `test_tweedie.R`: figures and goodness-of-fit tables from the saved simulation
    - `check_tweedie_sampler.R`: checks `rdts` draws against the exact pmf `ddts`, and shows which algorithm `rdts` uses
  - `power_tempering/`
    - `simulate_power.R`, `test_power.R`: as for Tweedie
    - `simulate_power_clt.R`, `test_power_clt.R`: the same with the CLT shortcut, for a tiny scale a
  - `exploratory/`: earlier checks and the first version of the power tempering experiment
- `output/`: everything the scripts write; the folders are in git, the files in them are ignored (see below)
  - `simulations/`: simulated draws, `simulatedData*.RData`
  - `results/`: goodness-of-fit p-values and summary tables, `testData*.RData`
  - `figures/png/`, `figures/pdf/`: each density and QQ plot, as PNG and as PDF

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
Rscript scripts/power_tempering/simulate_power.R
Rscript scripts/power_tempering/test_power.R
```

Output goes to `output/`. To use other folders, set these in `~/.Renviron`
and restart R. `ETSD_FIG_DIR` moves only the figures (its `png/` and `pdf/`
subfolders); `ETSD_OUTPUT_DIR` moves the rest:

```
ETSD_OUTPUT_DIR="~/path/to/output"
ETSD_FIG_DIR="~/path/to/Thesis_Final/pictures"
```

The test scripts read `simulatedDataPower.RData` / `simulatedDataTweedie.RData`
from `output/simulations/`. To redo the figures from the original thesis run,
copy `simulatedall.Rdata` (same layout) there and point `sim_file` in
`scripts/power_tempering/test_power.R` to it.
