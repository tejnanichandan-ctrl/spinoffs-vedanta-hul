# Setup for the PRESENTATION charts (figures/ppt/). Same data as the essay charts, but drawn for
# slides: bigger type, direct labels instead of legends, no in-chart titles (the slide panel carries
# the heading), white background, and brand colours so Vedanta and HUL read apart at a glance:
# Vedanta family = Yale blue / leaf green and three companions; HUL = Unilever blue.
suppressPackageStartupMessages({ library(ggplot2); library(dplyr); library(readr); library(tidyr) })

HEAD <- "Montserrat"   # numbers and labels
BODY <- "Inter"        # small text

ppt <- list(
  ved   = "#005298",  # Vedanta Ltd (Yale blue)
  alu   = "#5FA324",  # Vedanta Aluminium Metal (leaf green)
  oil   = "#00A0A0",  # Vedanta Oil and Gas
  pow   = "#D98300",  # Vedanta Power
  iron  = "#9B59B6",  # Vedanta Iron and Steel
  hul   = "#0066CC",  # Hindustan Unilever (Unilever blue)
  kwil  = "#7FB6F0",  # Kwality Wall's
  grey  = "#A9ADB3",  # "before" / reference values
  ink   = "#1E2329",
  sub   = "#5B616B",
  grid  = "#E3E6EA",
  gold  = "#9A6B1F"
)
ved_cols <- c("Vedanta Ltd" = ppt$ved, "Aluminium" = ppt$alu, "Power" = ppt$pow, "Oil & Gas" = ppt$oil, "Iron & Steel" = ppt$iron)

theme_ppt <- function(base = 15) {
  theme_minimal(base_size = base, base_family = BODY) +
    theme(plot.background = element_rect(fill = "white", colour = NA),
          panel.grid = element_blank(),
          axis.text = element_text(colour = ppt$sub, size = base - 2),
          axis.title = element_blank(), axis.ticks = element_blank(),
          legend.position = "none",
          plot.margin = margin(10, 14, 8, 10))
}
save_ppt <- function(p, name, width, height) {
  dir.create("figures/ppt", showWarnings = FALSE, recursive = TRUE)
  ggsave(file.path("figures/ppt", paste0(name, ".png")), p, width = width, height = height,
         dpi = 220, device = ragg::agg_png, bg = "white")
  message("saved figures/ppt/", name, ".png")
}
rs <- function(x, d = 2) paste0("₹", formatC(x, format = "f", digits = d, big.mark = ","))
