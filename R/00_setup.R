# Shared setup: packages, palette, theme and a save helper used by every figure script.
suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
  library(readr)
})

# Palette in the style of Indian business-newspaper charts (pink, maroon, mustard, brown, slate).
# Every series is also labelled directly, so colour is never the only cue.
pal <- list(
  navy   = "#8E1F4A",  # maroon: parent companies (Vedanta Ltd, HUL)
  blue   = "#E0217F",  # magenta: KWIL / resulting company
  orange = "#E0217F",  # magenta: Aluminium
  aqua   = "#8C4A1E",  # brown: Oil & Gas
  yellow = "#F2A81D",  # mustard: Power
  pink   = "#6B7B8C",  # slate: Iron & Steel
  grey   = "#B5B5B5",  # reference / "before" values
  ink    = "#1A1A1A",
  sub    = "#4D4D4D",
  panel  = "#F1F1EF"   # light grey chart panel
)
company_cols <- c(
  "Vedanta Ltd" = pal$navy, "Aluminium" = pal$orange, "Oil & Gas" = pal$aqua,
  "Power" = pal$yellow, "Iron & Steel" = pal$pink, "HUL" = pal$navy, "KWIL" = pal$blue
)

# Newspaper-style theme: grey panel, bold headline, one-line explainer, unit label,
# dashed light gridlines, legend at top-left, italic source line at the bottom.
theme_mint <- function(base = 10) {
  theme_minimal(base_size = base, base_family = "Roboto") +
    theme(
      plot.background = element_rect(fill = pal$panel, colour = NA),
      panel.grid.minor = element_blank(),
      panel.grid.major.y = element_blank(),
      panel.grid.major.x = element_line(colour = "#CFCFCF", linetype = "dashed", linewidth = 0.3),
      plot.title = element_text(family = "Roboto", face = "bold", size = base + 4, colour = pal$ink, margin = margin(b = 2)),
      plot.subtitle = element_text(size = base, colour = pal$sub, margin = margin(b = 6), lineheight = 1.1),
      plot.caption = element_text(size = base - 2, colour = pal$sub, face = "italic", hjust = 0, margin = margin(t = 8)),
      plot.title.position = "plot", plot.caption.position = "plot",
      axis.text = element_text(colour = pal$sub), axis.title = element_text(colour = pal$sub, size = base - 1),
      legend.position = "top", legend.justification = "left", legend.title = element_blank(),
      legend.key.size = unit(0.35, "cm"), legend.text = element_text(size = base - 1),
      plot.margin = margin(12, 14, 10, 12)
    )
}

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
         dpi = 250, device = ragg::agg_png, bg = pal$panel)
  message("saved figures/", name, ".png")
}

inr <- function(x, digits = 2) paste0("₹", formatC(x, format = "f", digits = digits, big.mark = ","))
