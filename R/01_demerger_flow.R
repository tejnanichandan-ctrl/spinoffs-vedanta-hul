# Figure 1: How a demerger works (concept diagram, no data)
source("R/00_setup.R")

boxes <- data.frame(
  x = c(1.7, 6, 10.3), y = 2.55,
  label = c("Demerged company\n(the parent)", "Resulting company\n(the new company)", "Parent's\nshareholders"),
  fill = c(pal$crimson, pal$mustard, pal$brown), txt = c("white", pal$ink, "white")
)
steps <- data.frame(x = c(3.85, 8.15), lab = c("1  Business moves\nat book value", "2  New shares, 1:1\n(no cash paid)"))
p <- ggplot() +
  headline("How a demerger works", "One business leaves the parent; the parent's own shareholders get the new company's shares", x = 0.15, y_top = 4.75) +
  geom_tile(data = boxes, aes(x, y, fill = fill), width = 3.1, height = 1.15) +
  geom_text(data = boxes, aes(x, y, label = label, colour = txt), family = FONTH, fontface = "bold", size = 3.6, lineheight = 0.95) +
  annotate("segment", x = c(3.3, 7.6), xend = c(4.4, 8.7), y = 2.55, yend = 2.55, linewidth = 1, colour = pal$ink,
           arrow = arrow(length = unit(0.22, "cm"), type = "closed")) +
  geom_text(data = steps, aes(x, 3.45, label = lab), family = FONT, size = 2.9, colour = pal$ink, lineheight = 0.95) +
  annotate("segment", x = 0.15, xend = 11.85, y = 1.55, yend = 1.55, colour = pal$grid, linetype = "dotted") +
  annotate("text", x = c(0.15, 4.25, 8.75), y = 1.2, hjust = 0, family = FONT, size = 2.95, colour = pal$ink,
           label = c("Law: Companies Act, 2013,\nss. 230–232 (NCLT approval)", "Tax: no tax if the conditions of\ns. 2(19AA) (1961 Act) / s. 2(35)\n(2025 Act) are met",
                     "Owners: the same people own\nboth companies on day one"), vjust = 1, lineheight = 0.95) +
  scale_fill_identity() + scale_colour_identity() +
  coord_cartesian(xlim = c(0.1, 12), ylim = c(0.2, 4.8), expand = FALSE, clip = "off") +
  theme_mint_void()
save_fig(p, "fig1_demerger_flow", 7.5, 3.0)
