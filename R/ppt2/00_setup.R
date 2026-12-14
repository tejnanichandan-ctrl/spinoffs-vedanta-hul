# PRESENTATION charts, v2 (case-competition style). Same data as before, redrawn so every chart has
# a visible frame: axis lines, light major gridlines, axis titles with units, bold direct labels and
# one callout per chart. Font = Inter (the deck's font). Vedanta family = greens + three companions,
# HUL family = blues, so colour means the same company on every slide (Gestalt: similarity).
# Palette checked with a colour-blind validator (CVD separation pass; labels carry low-contrast hues).
suppressPackageStartupMessages({ library(ggplot2); library(dplyr); library(readr); library(tidyr) })
FONT <- "Inter"
pal <- list(
  ved = "#2F6B1A", alu = "#4F8A2E", oil = "#5E9447", pow = "#8DB878", iron = "#B9D3A8",  # minimal palette: one green family
  hul = "#1F5FAE", kwil = "#8DB6E8",
  grey = "#B8BDC4", ink = "#1E2329", sub = "#5B616B", grid = "#E3E6EA", gold = "#1E2329"
)
ved_cols <- c("Vedanta Ltd" = pal$ved, "Aluminium" = pal$alu, "Oil & Gas" = pal$oil, "Power" = pal$pow, "Iron & Steel" = pal$iron)
theme_case <- function(base = 15) {
  theme_minimal(base_size = base, base_family = FONT) +
    theme(plot.background = element_rect(fill = "white", colour = NA),
          panel.grid.major.x = element_blank(), panel.grid.minor = element_blank(),
          panel.grid.major.y = element_line(colour = pal$grid, linewidth = 0.45),
          axis.line = element_line(colour = pal$ink, linewidth = 0.55),
          axis.ticks = element_line(colour = pal$ink, linewidth = 0.45), axis.ticks.length = unit(3.5, "pt"),
          axis.text = element_text(colour = pal$ink, size = base - 2),
          axis.title = element_text(colour = pal$sub, size = base - 3, face = "bold"),
          legend.position = "none", plot.margin = margin(10, 14, 8, 8))
}
save_case <- function(p, name, width, height) {
  dir.create("figures/ppt2", showWarnings = FALSE, recursive = TRUE)
  ggsave(file.path("figures/ppt2", paste0(name, ".png")), p, width = width, height = height,
         dpi = 220, device = ragg::agg_png, bg = "white")
  message("saved figures/ppt2/", name, ".png")
}
rs <- function(x, d = 2) paste0("₹", formatC(x, format = "f", digits = d, big.mark = ","))
