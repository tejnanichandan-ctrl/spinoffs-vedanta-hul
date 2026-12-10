# PPT chart: where the shareholder's original cost goes, as two donuts (Vedanta | HUL)
source("R/ppt/00_ppt_setup.R")
ca <- read_csv("data/cost_apportionment.csv", show_col_types = FALSE)
cols <- c(ved_cols, "HUL" = ppt$hul, "KWIL" = ppt$kwil)
donut <- function(g, order, centre_big, centre_small) {
  d <- ca |> filter(group == g) |> mutate(company = factor(company, levels = order)) |> arrange(company) |>
    mutate(end = cumsum(cost_share_pct), start = end - cost_share_pct)
  ggplot(d) +
    geom_rect(aes(xmin = 3, xmax = 4.4, ymin = start, ymax = end, fill = company), colour = "white", linewidth = 1.2) +
    annotate("text", x = 0, y = 0, label = centre_big, family = HEAD, fontface = "bold", size = 7, colour = cols[[order[1]]]) +
    coord_polar(theta = "y", clip = "off") + xlim(0, 4.4) +
    scale_fill_manual(values = cols) + theme_void() + theme(legend.position = "none")
}
legend_df <- function(g, order) ca |> filter(group == g) |> mutate(company = factor(company, levels = order)) |> arrange(company) |>
  mutate(y = rev(seq_along(company)), lab = paste0(company, "  ", formatC(cost_share_pct, format = "f", digits = 2), "%"))
leg <- function(df, head) ggplot(df, aes(0, y)) +
  annotate("text", x = -0.02, y = max(df$y) + 0.9, label = head, hjust = 0, family = BODY, size = 3.6, colour = ppt$sub) + geom_point(aes(colour = company), size = 6, shape = 15) +
  geom_text(aes(x = 0.12, label = lab), hjust = 0, family = HEAD, fontface = "bold", size = 4.3, colour = ppt$ink) +
  scale_colour_manual(values = cols) + xlim(-0.05, 1.3) + ylim(0.3, 6.4) + theme_void() + theme(legend.position = "none")
vo <- c("Vedanta Ltd", "Oil & Gas", "Power", "Aluminium", "Iron & Steel"); ho <- c("HUL", "KWIL")
library(patchwork)
p <- (donut("Vedanta", vo, "52.3%", "kept by\nVedanta Ltd") + leg(legend_df("Vedanta", vo), "Share of cost") +
      donut("HUL", ho, "98.1%", "kept by\nHUL") + leg(legend_df("HUL", ho), "Share of cost")) +
  plot_layout(widths = c(1, 1.05, 1, 0.8)) & theme(plot.background = element_rect(fill = "white", colour = NA))
save_ppt(p, "ppt_cost_donuts", 8.3, 2.7)
