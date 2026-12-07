################################################################################
# Shared setup, sourced at the top of every ETSD script once the script has
# found the repository root and stored it in `etsd_root`.
#
#   * loads the packages every script needs
#   * sources the helper functions in R/
#   * defines where output is read and written:
#
#     output/
#     ├── simulations/   simulated draws (.RData), from scripts/*/simulate_*.R
#     ├── results/       goodness-of-fit p-values and tables (.RData), from test_*.R
#     └── figures/
#         ├── png/       density and QQ plots as PNG
#         └── pdf/       the same plots as PDF (vector graphics, for LaTeX)
#
# output/ sits inside the repository; the files in it are git-ignored. To use
# other folders (for example the Google Drive thesis folders), set these in
# ~/.Renviron and restart R. ETSD_FIG_DIR overrides only the figures,
# ETSD_OUTPUT_DIR the rest:
#   ETSD_OUTPUT_DIR="~/path/to/output"
#   ETSD_FIG_DIR="~/path/to/Thesis_Final/pictures"
################################################################################

suppressPackageStartupMessages({
  library(DTS)       # rdts(), ddts(): discrete tempered stable draws and pmf
  library(ggplot2)
})
# Beta-prime tempering with a scale, tp = c(beta, rho, scale), is new in 0.2.0.
if (packageVersion("DTS") < "0.2.0") {
  stop("ETSD needs DTS >= 0.2.0; installed: ", packageVersion("DTS"), ".\n",
       "Install it from the DTS repository: R CMD INSTALL path/to/DTS")
}

for (helper in c("dts_params.R", "beta_prime_clt.R",
                 "limit_law.R", "plots.R", "gof.R")) {
  source(file.path(etsd_root, "R", helper))
}
rm(helper)

output_dir  <- path.expand(Sys.getenv("ETSD_OUTPUT_DIR", file.path(etsd_root, "output")))
sim_dir     <- file.path(output_dir, "simulations")
results_dir <- file.path(output_dir, "results")
fig_dir     <- path.expand(Sys.getenv("ETSD_FIG_DIR", file.path(output_dir, "figures")))
for (d in c(sim_dir, results_dir, file.path(fig_dir, c("png", "pdf")))) {
  dir.create(d, showWarnings = FALSE, recursive = TRUE)
}
rm(d)

sim_path    <- function(file) file.path(sim_dir, file)
result_path <- function(file) file.path(results_dir, file)
# `name` without extension; format is "png" or "pdf".
fig_path    <- function(name, format) file.path(fig_dir, format, paste0(name, ".", format))
