################################################################################
# Comparison figures: the limiting law (solid black) against the scaled DTS
# approximations a X_a for a = 0.5, 0.1, 0.01, 0.0001.
################################################################################

# Styling of the approximation curves, in the order a = 0.5, 0.1, 0.01, 0.0001.
approx_style <- list(
  colour   = c("orange4", "green3", "steelblue3", "red2"),
  linetype = c("dotted", "dotdash", "twodash", "longdash"),
  shape    = c("plus", "cross", "asterisk", "square open")
)

fmt_num <- function(v) vapply(v, format, character(1), scientific = FALSE)

approx_label <- function(family, a) sprintf("%s, a = %s", family, fmt_num(a))
limit_label  <- function(family, alpha) sprintf("%s, alpha = %s", family, fmt_num(alpha))

# File-name tag for alpha: 0.25 -> "25", 0.5 -> "5", 0.75 -> "75".
alpha_tag <- function(alpha) sub("^0\\.", "", fmt_num(alpha))

comparison_theme <- function(key_width_mm) {
  theme_bw() +
    theme(legend.key.width = unit(key_width_mm, "mm"),
          legend.position = "inside",
          legend.position.inside = c(0, 1),
          legend.justification = c(0, 1),
          legend.box.background = element_blank(),
          legend.background = element_blank(),
          panel.grid.major = element_blank(),
          panel.grid.minor = element_blank())
}

# Limiting density against kernel density estimates of the samples.
#   x, limit_density : grid and limiting density on it
#   samples, labels  : one numeric vector and one legend label per curve
#   adjust           : bandwidth multipliers (as in geom_density), one per curve
#   xlim             : plotting window, or NULL for the full data range
# Densities are computed from all of each sample. (The old xlim() dropped the
# points outside the window before estimating, which inflates the curve.)
plot_density_comparison <- function(x, limit_density, limit_lab, samples, labels,
                                    adjust = rep(1, length(samples)), xlim = NULL,
                                    colours   = approx_style$colour[seq_along(samples)],
                                    linetypes = approx_style$linetype[seq_along(samples)]) {
  curves <- lapply(seq_along(samples), function(j) {
    rng <- if (is.null(xlim)) range(samples[[j]]) else xlim
    d <- density(samples[[j]], adjust = adjust[j], from = rng[1], to = rng[2], n = 1024)
    data.frame(x = d$x, y = d$y, curve = labels[j])
  })
  curves <- do.call(rbind, c(list(data.frame(x = x, y = limit_density, curve = limit_lab)), curves))

  keys   <- c(limit_lab, labels)
  breaks <- c(limit_lab, rev(labels))
  p <- ggplot(curves, aes(x, y, colour = curve, linetype = curve)) +
    geom_line() +
    scale_colour_manual(name = "", values = setNames(c("black", colours), keys), breaks = breaks) +
    scale_linetype_manual(name = "", values = setNames(c("solid", linetypes), keys), breaks = breaks) +
    comparison_theme(25) +
    xlab("") +
    ylab("")
  if (!is.null(xlim)) p <- p + coord_cartesian(xlim = xlim)
  p
}

# QQ plots of each sample against the limiting quantile function qfun, plus a
# sample drawn from the limit itself as a reference.
#   diag : the y = x line is drawn from (-diag, -diag) to (diag, diag)
# The theoretical quantiles qfun(ppoints(n)) (what stat_qq uses) are computed
# once per sample size here; stat_qq would call qfun again for every layer
# each time the plot is drawn or saved.
plot_qq_comparison <- function(samples, labels, qfun, limit_sample, limit_lab, diag,
                               colours = approx_style$colour[seq_along(samples)],
                               shapes  = approx_style$shape[seq_along(samples)]) {
  theoretical <- list()
  add_qq <- function(p, s, lab, alpha) {
    n <- as.character(length(s))
    if (is.null(theoretical[[n]])) theoretical[[n]] <<- qfun(ppoints(length(s)))
    p + geom_point(data = data.frame(theoretical = theoretical[[n]], sample = sort(s), lab = lab),
                   aes(theoretical, sample, colour = lab, shape = lab), alpha = alpha)
  }
  p <- ggplot()
  for (j in seq_along(samples)) p <- add_qq(p, samples[[j]], labels[j], 0.3 + 0.1 * j)
  p <- add_qq(p, limit_sample, limit_lab, 0.5)

  keys   <- c(limit_lab, labels)
  breaks <- c(limit_lab, rev(labels))
  p +
    annotate("segment", x = -diag, y = -diag, xend = diag, yend = diag, colour = "black") +
    scale_colour_manual(name = "", values = setNames(c("black", colours), keys), breaks = breaks) +
    scale_shape_manual(name = "", values = setNames(c("circle open", shapes), keys), breaks = breaks) +
    comparison_theme(5) +
    xlab("") +
    ylab("")
}

# Saves `plot` as fig_dir/png/<name>.png and fig_dir/pdf/<name>.pdf, with a
# fixed size so the files do not depend on the size of the plot pane.
save_fig <- function(plot, name, width = 12, height = 5, dpi = 300) {
  ggsave(fig_path(name, "png"), plot, width = width, height = height, dpi = dpi)
  ggsave(fig_path(name, "pdf"), plot, width = width, height = height)
}
