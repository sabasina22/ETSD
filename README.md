# ETSD: simulating tempered stable distributions by discrete approximation

R code for the simulation study in

> M. Grabchak and S. Saba (2025). On approximations of subordinators in
> $L^p$ and the simulation of tempered stable distributions. *Statistics and
> Computing*, 35(3), 54.
> [doi:10.1007/s11222-025-10586-x](https://link.springer.com/article/10.1007/s11222-025-10586-x)
> (open access; preprint: [arXiv:2409.09909](https://arxiv.org/abs/2409.09909))

Outside a few special cases, no exact method is known for simulating tempered
stable (TS) distributions. The paper shows that a TS random variable can be
approximated by a scaled count variable that is easy to simulate, and bounds the
error. The scripts here simulate the approximation for two TS families and
compare it with the exact limit.

## Results of the paper

Let $X$ be a subordinator (a positive, infinitely divisible random variable) and
let $Z$ be an independent Poisson process with rate 1. For $a > 0$, define the
scaled Poisson mixture

$$Y_a = a Z(X/a),$$

which takes values in $0, a, 2a, \dots$. The paper also treats differences of
two such variables, which cover distributions on the whole real line, and Lévy
processes $Z$ more general than the Poisson process.

**Convergence (Proposition 1).** $Y_a \to X$ in distribution as $a \downarrow 0$.

**Rates (Theorems 1 and 2).** Let $F_a$ and $F$ be the distribution functions of
$Y_a$ and $X$. Under moment conditions stated in the paper:

| Distance | General $X$ (integrable characteristic function) | $X$ tempered stable, index $\alpha \in (0, 1)$ |
|---|---|---|
| Kolmogorov, $\lVert F_a - F \rVert_\infty$ | $O(a^{1/2})$ | $O(a^{1/(2-\alpha)})$ |
| $L^p$, $\lVert F_a - F \rVert_p$ | $O(a^{1/(2p)})$ | $O(a^{1/(p(2-\alpha))})$ |

The case $p = 1$ is the Wasserstein distance. The TS rate is always the faster of
the two.

**Simulation (Section 4).** $Y_a$ is a compound Poisson sum, and for TS
distributions its jumps can be drawn by rejection sampling. Drawing $Y_a$ with a
small $a$ therefore gives an approximate draw of $X$.

**Extensions (Section 7).** The paper also gives rates when the characteristic
function of $X$ is not integrable, and for normal variance mixtures.

### Numerical results

The study covers two symmetric families: classical tempered stable (CTS, with
$\ell = 0.5$) and power tempered (PT, with $\ell = 1$), both with $c = 1$. For each
$\alpha$ and $a$, 100 samples of 5000 observations are tested against the exact
limit with the Kolmogorov–Smirnov (KS) and Cramér–von Mises (CvM) tests. If the
approximation were exact, the mean p-value would be about 0.5.

Mean p-values, from Table 2 of the paper:

| α | a | KS, CTS | CvM, CTS | KS, PT | CvM, PT |
|---|---|---|---|---|---|
| 0.25 | 0.01 | 0.2620 | 0.4019 | 0.3797 | 0.4506 |
| 0.25 | 0.0001 | 0.4722 | 0.4643 | 0.5142 | 0.5057 |
| 0.50 | 0.01 | 0.2221 | 0.3773 | 0.3918 | 0.4664 |
| 0.50 | 0.0001 | 0.4644 | 0.4626 | 0.4805 | 0.4887 |
| 0.75 | 0.01 | 0.0564 | 0.0800 | 0.3484 | 0.4026 |
| 0.75 | 0.0001 | 0.5113 | 0.5125 | 0.4886 | 0.4853 |

For $a = 0.5$ and $a = 0.1$, every mean p-value is at most 0.001, so the
approximation is clearly rejected. At $a = 0.0001$ the tests no longer separate
the approximation from the limit, which suggests that it works well there.

## Which script reproduces what

| In the paper | Scripts |
|---|---|
| Figure 1 and the CTS columns of Table 2 | `scripts/tweedie/simulate_tweedie.R`, then `test_tweedie.R` |
| Figure 2 and the PT columns of Table 2 | `scripts/power_tempering/simulate_power.R`, then `test_power.R` |
| Table 1 (acceptance probabilities) | `scripts/tweedie/check_tweedie_sampler.R`, which prints the larger of the two values in each row |

The simulations are random, so new runs give slightly different p-values from
those in the paper.

## Installation

You need R, a C++ compiler, and version 0.2.0 or later of the
[DTS](https://github.com/sabasina22/DTS) package, which draws the discrete
tempered stable variables. The DTS release on CRAN is older, so install it from
GitHub:

```r
install.packages(c("ggplot2", "SymTS", "goftest", "remotes"))
remotes::install_github("sabasina22/DTS")
```

[SymTS](https://cran.r-project.org/package=SymTS) provides the exact density,
distribution function and quantiles of the limits.

## Running

Clone the repository and run the scripts from inside it. Run each simulation
script before its test script:

```sh
git clone https://github.com/sabasina22/ETSD.git
cd ETSD

# CTS
Rscript scripts/tweedie/simulate_tweedie.R
Rscript scripts/tweedie/test_tweedie.R

# PT
Rscript scripts/power_tempering/simulate_power.R
Rscript scripts/power_tempering/test_power.R
```

The slowest setting is PT with α = 0.75 and a = 0.0001, at about 15 seconds per
sample, or 25 minutes for all 100.

Results go to `output/`, which git ignores apart from its empty folders:

| Folder | Contents |
|---|---|
| `output/simulations/` | simulated draws (`.RData`) |
| `output/results/` | p-values and summary tables (`.RData`) |
| `output/figures/png/`, `output/figures/pdf/` | density and QQ plots |

To write somewhere else, set these in `~/.Renviron` and restart R.
`ETSD_FIG_DIR` moves only the figures, and `ETSD_OUTPUT_DIR` moves everything
else:

```
ETSD_OUTPUT_DIR="~/path/to/output"
ETSD_FIG_DIR="~/path/to/figures"
```

## How the code works

The scripts write $Y_a = a X_a$, where $X_a$ has a discrete tempered stable (DTS)
distribution. If the limit has Lévy density $\eta q(x) x^{-1-\alpha}$ on
$x > 0$, then

$$X_a \sim \mathrm{DTS}_\alpha \big( q(a \cdot), a^{-\alpha} \eta \big).$$

Each sample is made in three steps: draw $X_a$ with `DTS::rdts`, multiply by $a$,
and take differences of independent draws to get a symmetric sample.

| Family | Tempering q(x) | Distribution of X_a | Limit in SymTS |
|---|---|---|---|
| CTS | exp(-x/ℓ) | Poisson-Tweedie | `dCTS(alpha, c = 1, ell = 0.5)` |
| PT | Laplace transform of BetaPrime(ℓ+1, α+1) | beta-prime tempered DTS | `dPowTS(alpha, c = 1, ell = 1)` |

Two points to know when reading or changing the code:

- **The scale $a$ also enters the tempering function**, through the `tp` argument
  of `rdts`. Multiplying draws of an unscaled $X$ by $a$ does not converge to the
  limit. `R/dts_params.R` sets the arguments for each family.
- **Numbering and notation differ from the paper.** Script comments call the
  convergence result Proposition 2; in the paper it is Proposition 1. The
  tempering function is $q$ in the code and $g$ in the paper.

### Layout

```
R/                         shared code, loaded by every script through setup.R
  setup.R                  packages, helper functions and output paths
  dts_params.R             rdts arguments for each family, and symmetrize()
  limit_law.R              fast tabulated version of the exact limit
  plots.R                  density and QQ plots
  gof.R                    KS and Cramér–von Mises tests
  beta_prime_clt.R         normal approximation for very small a

scripts/
  tweedie/                 CTS experiment and sampler check
  power_tempering/         PT experiment; the *_clt.R scripts use the normal
                           approximation and are not part of the paper
  exploratory/             earlier checks
```

## Citation

If you use this code, please cite the paper:

```bibtex
@article{GrabchakSaba2025,
  author  = {Grabchak, Michael and Saba, Sina},
  title   = {On approximations of subordinators in {$L^p$} and the simulation of tempered stable distributions},
  journal = {Statistics and Computing},
  volume  = {35},
  number  = {3},
  pages   = {54},
  year    = {2025},
  doi     = {10.1007/s11222-025-10586-x}
}
```

## License

Copyright (C) Sina Saba. The code in this repository is free software under the
[GNU General Public License](LICENSE), version 3 or (at your option) any later
version. It comes with no warranty.

The paper is a separate work, published under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
