# Shared setup: packages, palette, theme and a save helper used by every figure script.
# Style copied from the charts in Mint (Mumbai), e.g. "Vedanta split sparks value hunt", 16 June 2026, p. 4:
# light grey panel, bold headline + one-line explainer, square legend keys, dotted gridlines,
# italic "Source:" line at the bottom, coral label boxes. Mint's own typeface (Sanomat Sans) is
# a paid font, so we use Inter, the closest free match.
suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
  library(readr)
})

FONT  <- "Inter"          # body text, axis labels, legend
FONTH <- "Inter Display"  # headlines

# Colours sampled from the Mint page, plus a blue and a green so five companies can be told apart.
pal <- list(
  crimson = "#CF4B6A",  # parent companies (Vedanta Ltd, HUL)
  mustard = "#F8A111",  # Vedanta Aluminium Metal / Kwality Wall's
  brown   = "#AF6126",  # Vedanta Oil and Gas
  blue    = "#2B6C9E",  # Vedanta Power
  green   = "#5BA05A",  # Vedanta Iron and Steel
  coral   = "#E76752",  # label boxes ("NEW ENTITIES" style)
  pinkfill= "#EBD8DC",
  grey    = "#A7A5A5",  # "before" / reference values
  ink     = "#231F20",
  sub     = "#4D4D4D",
  grid    = "#C9C7C7",
  panel   = "#F0EFEF"
)
company_cols <- c(
  "Vedanta Ltd" = pal$crimson, "Aluminium" = pal$mustard, "Oil & Gas" = pal$brown,
  "Power" = pal$blue, "Iron & Steel" = pal$green, "HUL" = pal$crimson, "KWIL" = pal$mustard
)

theme_mint <- function(base = 9.5, grid = "x") {
  t <- theme_minimal(base_size = base, base_family = FONT) +
    theme(
      plot.background  = element_rect(fill = pal$panel, colour = NA),
      panel.grid       = element_blank(),
      plot.title       = element_text(family = FONTH, face = "bold", size = base + 6.5, colour = pal$ink, margin = margin(b = 3)),
      plot.subtitle    = element_text(size = base + 0.5, colour = pal$ink, margin = margin(b = 8), lineheight = 1.1),
      plot.caption     = element_text(size = base - 1.5, colour = pal$sub, face = "italic", hjust = 0, margin = margin(t = 8)),
      plot.title.position = "plot", plot.caption.position = "plot",
      axis.text        = element_text(colour = pal$sub, size = base - 1),
      axis.title       = element_text(colour = pal$sub, size = base - 1),
      axis.ticks       = element_blank(),
      legend.position  = "top", legend.justification = "left", legend.title = element_blank(),
      legend.key.size  = unit(0.3, "cm"), legend.text = element_text(size = base - 0.5, face = "bold", colour = pal$ink),
      legend.margin    = margin(0, 0, 2, 0), legend.box.margin = margin(0, 0, 0, -8),
      plot.margin      = margin(14, 16, 10, 14)
    )
  gl <- element_line(colour = pal$grid, linetype = "dotted", linewidth = 0.45)
  if (grid == "x") t <- t + theme(panel.grid.major.x = gl)
  if (grid == "y") t <- t + theme(panel.grid.major.y = gl, axis.line.x = element_line(colour = pal$ink, linewidth = 0.4))
  t
}
theme_mint_void <- function() theme_void(base_family = FONT) +
  theme(plot.background = element_rect(fill = pal$panel, colour = NA), plot.margin = margin(12, 14, 10, 14))

# Mint-style headline block for diagram figures (drawn with annotate rather than labs()).
headline <- function(title, sub, x = 0, y_top) list(
  annotate("text", x = x, y = y_top, label = title, hjust = 0, vjust = 1, family = FONTH, fontface = "bold", size = 5.6, colour = pal$ink),
  annotate("text", x = x, y = y_top - 0.42, label = sub, hjust = 0, vjust = 1, family = FONT, size = 3.4, colour = pal$ink)
)
source_line <- function(txt, x = 0, y) annotate("text", x = x, y = y, label = txt, hjust = 0, vjust = 0, family = FONT,
                                               fontface = "italic", size = 2.7, colour = pal$sub)
coral_box <- function(x, y, label, w = 2, h = 0.38) list(
  annotate("rect", xmin = x, xmax = x + w, ymin = y - h, ymax = y, fill = pal$coral),
  annotate("text", x = x + w / 2, y = y - h / 2, label = label, family = FONTH, fontface = "bold", colour = "white", size = 3.3)
)

# Save as a high-resolution PNG with ragg (renders the rupee sign correctly).
save_fig <- function(p, name, width = 7.5, height = 3) {
  dir.create("figures", showWarnings = FALSE)
  ggsave(file.path("figures", paste0(name, ".png")), p, width = width, height = height,
         dpi = 250, device = ragg::agg_png, bg = pal$panel)
  message("saved figures/", name, ".png")
}

inr <- function(x, digits = 2) paste0("₹", formatC(x, format = "f", digits = digits, big.mark = ","))
