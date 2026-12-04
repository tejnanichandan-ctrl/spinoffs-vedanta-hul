# Shared setup: packages, palette, theme and a save helper used by every figure script.
suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
  library(readr)
})

# Categorical palette (validated for colour-blind separation), used in a fixed order.
pal <- list(
  navy   = "#1F4E79",  # parent companies (Vedanta Ltd, HUL)
  blue   = "#257de0",  # KWIL / resulting company
  orange = "#f47230",  # Aluminium
  aqua   = "#00b894",  # Oil & Gas
  yellow = "#f2a600",  # Power
  pink   = "#ee7fac",  # Iron & Steel
  grey   = "#8a8f99",  # reference / "before" values
  ink    = "#222222",
  sub    = "#555555"
)
company_cols <- c(
  "Vedanta Ltd" = pal$navy, "Aluminium" = pal$orange, "Oil & Gas" = pal$aqua,
  "Power" = pal$yellow, "Iron & Steel" = pal$pink, "HUL" = pal$navy, "KWIL" = pal$blue
)

theme_report <- function(base = 11) {
  theme_minimal(base_size = base, base_family = "DejaVu Sans") +
    theme(
      panel.grid.minor = element_blank(),
      panel.grid.major.y = element_blank(),
      panel.grid.major.x = element_line(colour = "#eeeeee"),
      axis.text = element_text(colour = pal$sub),
      axis.title = element_text(colour = pal$sub),
      plot.title = element_text(colour = pal$ink, face = "bold", size = base + 1),
      legend.position = "bottom",
      legend.title = element_blank(),
      plot.background = element_rect(fill = "white", colour = NA)
    )
}

# Save as a high-resolution PNG with ragg (renders the rupee sign correctly).
save_fig <- function(p, name, width = 7.5, height = 3) {
  dir.create("figures", showWarnings = FALSE)
  ggsave(file.path("figures", paste0(name, ".png")), p, width = width, height = height,
         dpi = 250, device = ragg::agg_png, bg = "white")
  message("saved figures/", name, ".png")
}

inr <- function(x, digits = 2) paste0("₹", formatC(x, format = "f", digits = digits, big.mark = ","))
