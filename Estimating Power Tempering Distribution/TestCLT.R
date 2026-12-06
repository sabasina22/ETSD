################################################################################
# Density of the CLT-shortcut samples (PowerTemperingSimulationCLT.R) against
# their limit PowTS(alpha, c, ell).
#
# Input:  All_sim_CLT and its settings from simulatedDataPower75_CLT.RData
# Output: pdf_power_alpha75CLT.png in fig_dir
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

clt <- new.env()
load(data_path("simulatedDataPower75_CLT.RData"), envir = clt)
# Files written by the current simulation script store their settings; for the
# older thesis file fall back to the values it was run with.
alpha <- if (exists("alpha", clt, inherits = FALSE)) clt$alpha else 0.75
a     <- if (exists("a",     clt, inherits = FALSE)) clt$a     else 0.00001
ell   <- if (exists("ell",   clt, inherits = FALSE)) clt$ell   else 5
c_ts  <- if (exists("c_ts",  clt, inherits = FALSE)) clt$c_ts  else 1

plot_rep <- 1
x <- seq(-10, 10, by = 0.01)

pdf_clt <- plot_density_comparison(
  x, dPowTS(x, alpha = alpha, c = c_ts, ell = ell),
  limit_label("Power-Tempering", alpha),
  samples   = list(clt$All_sim_CLT[[1]][[plot_rep]]),
  labels    = paste0(approx_label("Beta-Prime-Tempering", a), ", CLT"),
  xlim      = c(-6, 6),
  colours   = "purple4",
  linetypes = "solid")
pdf_clt

save_fig(pdf_clt, sprintf("pdf_power_alpha%sCLT.png", alpha_tag(alpha)))
