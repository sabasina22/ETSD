################################################################################
# Shared setup, sourced at the top of every ETSD script once the script has
# found the repository root and stored it in `etsd_root`.
#
#   * loads the packages every script needs
#   * sources the helper functions in R/
#   * defines where simulated data (.RData) and figures are read and written
#
# Data and figures default to data/ and figures/ inside the repository. To use
# other folders (for example the Google Drive thesis folders), set these in
# ~/.Renviron and restart R:
#   ETSD_DATA_DIR="~/path/to/data"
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

data_dir <- path.expand(Sys.getenv("ETSD_DATA_DIR", file.path(etsd_root, "data")))
fig_dir  <- path.expand(Sys.getenv("ETSD_FIG_DIR",  file.path(etsd_root, "figures")))
dir.create(data_dir, showWarnings = FALSE, recursive = TRUE)
dir.create(fig_dir,  showWarnings = FALSE, recursive = TRUE)

data_path <- function(file) file.path(data_dir, file)
fig_path  <- function(file) file.path(fig_dir, file)
