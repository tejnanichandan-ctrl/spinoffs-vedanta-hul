# Figure 1: How a demerger works (concept diagram, no data)
source("R/00_setup.R")

boxes <- data.frame(
  x = c(1.5, 6, 10.5), y = 3,
  label = c("Demerged company\n(parent)", "Resulting company\n(new)", "Parent's\nshareholders"),
  fill = c(pal$navy, pal$blue, pal$yellow), txt = c("white", "white", pal$ink)
)
p <- ggplot() +
  geom_tile(data = boxes, aes(x, y, fill = fill), width = 3, height = 1.3) +
  geom_text(data = boxes, aes(x, y, label = label, colour = txt), fontface = "bold", size = 3.6, lineheight = 0.9) +
  annotate("segment", x = 3.1, xend = 4.4, y = 3, yend = 3, linewidth = 0.9, colour = pal$sub,
           arrow = arrow(length = unit(0.25, "cm"), type = "closed")) +
  annotate("segment", x = 7.6, xend = 8.9, y = 3, yend = 3, linewidth = 0.9, colour = pal$sub,
           arrow = arrow(length = unit(0.25, "cm"), type = "closed")) +
  annotate("text", x = 3.75, y = 4.05, label = "business\nundertaking", size = 3.1, fontface = "italic", colour = pal$sub, lineheight = 0.9) +
  annotate("text", x = 8.25, y = 4.05, label = "new shares\n1:1", size = 3.1, fontface = "italic", colour = pal$sub, lineheight = 0.9) +
  annotate("text", x = 6, y = 1.6, size = 3.3, colour = pal$ink,
           label = "Assets and liabilities move at book value  \u2022  no cash is paid  \u2022  same owners hold both companies") +
  annotate("text", x = 6, y = 1.0, size = 3.0, colour = pal$sub,
           label = "Legal route: Companies Act, 2013, ss. 230\u2013232 (NCLT)   |   Tax-neutral: Income-tax Act, 2025, s. 2(35)") +
  scale_fill_identity() + scale_colour_identity() +
  coord_cartesian(xlim = c(-0.2, 12.2), ylim = c(0.6, 4.5)) +
  theme_void() + theme(plot.background = element_rect(fill = pal$panel, colour = NA))
save_fig(p, "fig1_demerger_flow", 7.5, 2.9)
