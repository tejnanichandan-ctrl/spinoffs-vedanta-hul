# Figure 8: Three lessons from the two cases (summary graphic, no data)
source("R/00_setup.R")

cards <- data.frame(
  x = c(2, 6, 10), n = c("1", "2", "3"),
  title = c("Value moves,\nnot lost", "One tool,\ntwo strategies", "Book \u2260 market"),
  body = c("Ex-date fall = value\npassed to shareholders", "Vedanta unlocks value;\nHUL follows its parent", "Cost split by net worth;\nmarket prices differ"),
  col = c(pal$blue, pal$orange, pal$aqua)
)
p <- ggplot(cards) +
  geom_tile(aes(x, 1.5), width = 3.7, height = 2.7, fill = "#F3F6FA", colour = pal$navy, linetype = "dashed", linewidth = 0.6) +
  geom_text(aes(x - 1.45, 2.3, label = n, colour = col), fontface = "bold", size = 8) +
  geom_text(aes(x - 0.95, 2.25, label = title), hjust = 0, fontface = "bold", size = 3.5, lineheight = 0.9) +
  geom_text(aes(x, 0.85, label = body), size = 3.1, colour = pal$sub, lineheight = 0.9) +
  scale_colour_identity() +
  coord_cartesian(xlim = c(0, 12), ylim = c(0, 3)) +
  theme_void() + theme(plot.background = element_rect(fill = "white", colour = NA))
save_fig(p, "fig8_takeaways", 7.5, 2.2)
