# Figure 9: "Spin-offs in numbers" strip of headline figures (newspaper style)
source("R/00_setup.R")

v <- read_csv("data/vedanta_value_per_share.csv", show_col_types = FALSE)
k <- read_csv("data/kwil_listing.csv", show_col_types = FALSE)
after <- sum(v$value_inr[v$stage == "After"]); before <- v$value_inr[v$stage == "Before"]
tiles <- data.frame(
  x = 1:5,
  big = c("1 → 5", inr(after, 0), sprintf("%+.1f%%", (after - before) / before * 100),
          sprintf("%.1f%%", (k$value_inr[2] - k$value_inr[1]) / k$value_inr[1] * 100), "7.15%"),
  small = c("Vedanta Ltd became five\nlisted companies,\n1:1 in each",
            "value of one original\nVedanta share after\nlisting (15 Jun 2026)",
            "gain over the\npre-demerger price\nof ₹787.50",
            "Kwality Wall's listing\nprice vs its reference\nprice (16 Feb 2026)",
            "share of cost given to\nVedanta Aluminium, the\nhighest-priced listing"),
  col = c(pal$navy, pal$blue, pal$navy, pal$blue, pal$navy)
)
p <- ggplot(tiles) +
  geom_text(aes(x, 1.55, label = big, colour = col), size = 7.2, fontface = "bold", family = "Roboto") +
  geom_text(aes(x, 0.85, label = small), size = 2.9, colour = pal$sub, lineheight = 0.95, family = "Roboto") +
  geom_segment(data = data.frame(x = 1.5:4.5), aes(x = x, xend = x, y = 0.45, yend = 1.85), colour = "#CFCFCF", linewidth = 0.4) +
  annotate("text", x = 0.5, y = 2.25, label = "SPIN-OFFS IN NUMBERS", hjust = 0, fontface = "bold", size = 4.2, colour = pal$ink, family = "Roboto") +
  scale_colour_identity() +
  coord_cartesian(xlim = c(0.5, 5.5), ylim = c(0.4, 2.4)) +
  theme_void() + theme(plot.background = element_rect(fill = pal$panel, colour = NA), plot.margin = margin(8, 10, 8, 10))
save_fig(p, "fig9_numbers_strip", 7.5, 1.9)
