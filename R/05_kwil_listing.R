# Figure 5: Kwality Wall's listing vs reference price, plus HUL after the demerger
source("R/00_setup.R")

k <- read_csv("data/kwil_listing.csv", show_col_types = FALSE) |>
  mutate(measure = factor(measure, levels = measure))
h <- read_csv("data/hul_post_demerger.csv", show_col_types = FALSE)
disc <- (k$value_inr[2] - k$value_inr[1]) / k$value_inr[1] * 100

p1 <- ggplot(k, aes(measure, value_inr, fill = measure)) +
  geom_col(width = 0.55) +
  geom_text(aes(label = inr(value_inr)), vjust = -0.5, fontface = "bold", size = 3.6) +
  scale_fill_manual(values = c(pal$grey, pal$blue), guide = "none") +
  scale_y_continuous(limits = c(0, 50), expand = c(0, 0)) +
  labs(title = sprintf("KWIL listing, 16 Feb 2026: %.1f%%", disc), x = NULL, y = "\u20b9 per share") +
  theme_report(10) + theme(panel.grid.major.y = element_line(colour = "#eeeeee"), panel.grid.major.x = element_blank())

tiles <- data.frame(y = c(0.7, 0.2), big = sprintf("%+.2f%%", h$value_pct),
                    small = paste0(h$metric, "\n", h$label))
p2 <- ggplot(tiles) +
  geom_text(aes(0, y + 0.08, label = big), hjust = 0, fontface = "bold", size = 7, colour = pal$navy) +
  geom_text(aes(0, y - 0.1, label = small), hjust = 0, size = 3, colour = pal$sub, lineheight = 0.9) +
  coord_cartesian(xlim = c(0, 1), ylim = c(0, 1)) + theme_void()

# combine side by side without extra packages
dir.create("figures", showWarnings = FALSE)
ragg::agg_png("figures/fig5_kwil_listing.png", width = 7.5, height = 2.8, units = "in", res = 250, background = "white")
grid::grid.newpage()
grid::pushViewport(grid::viewport(layout = grid::grid.layout(1, 2, widths = grid::unit(c(1.3, 1), "null"))))
print(p1, vp = grid::viewport(layout.pos.row = 1, layout.pos.col = 1))
print(p2, vp = grid::viewport(layout.pos.row = 1, layout.pos.col = 2))
invisible(dev.off()); message("saved figures/fig5_kwil_listing.png")
