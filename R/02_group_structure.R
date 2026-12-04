# Figure 2: Group structure after each demerger (Vedanta 1 into 5, HUL 1 into 2)
source("R/00_setup.R")

kids <- data.frame(
  x = c(1.0, 2.9, 4.8, 6.7), y = 1.9,
  label = c("Aluminium\nMetal", "Oil & Gas", "Power", "Iron &\nSteel"),
  fill = c(pal$orange, pal$aqua, pal$yellow, pal$pink),
  txt = c("white", "white", pal$ink, "white")
)
parents <- data.frame(
  x = c(3.85, 10.1), y = 3.7,
  label = c("Vedanta Ltd\n(keeps zinc, silver, base metals)", "Hindustan\nUnilever Ltd"),
  w = c(4.8, 3.4)
)
p <- ggplot() +
  geom_segment(data = kids, aes(x = 3.85, y = 3.2, xend = x, yend = 2.4), colour = "#888888", linewidth = 0.7) +
  annotate("segment", x = 10.1, xend = 10.1, y = 3.2, yend = 2.4, colour = "#888888", linewidth = 0.7) +
  geom_tile(data = parents, aes(x, y, width = w), height = 1, fill = pal$navy) +
  geom_text(data = parents, aes(x, y, label = label), colour = "white", fontface = "bold", size = 3.2, lineheight = 0.9) +
  geom_tile(data = kids, aes(x, y, fill = fill), width = 1.7, height = 1) +
  geom_text(data = kids, aes(x, y, label = label, colour = txt), fontface = "bold", size = 3.1, lineheight = 0.9) +
  annotate("tile", x = 10.1, y = 1.9, width = 3, height = 1, fill = pal$blue) +
  annotate("text", x = 10.1, y = 1.9, label = "Kwality Wall's\n(India) Ltd", colour = "white", fontface = "bold", size = 3.2, lineheight = 0.9) +
  annotate("text", x = 3.85, y = 4.75, label = "Vedanta Ltd: one into five", fontface = "bold", size = 4, colour = pal$ink) +
  annotate("text", x = 10.1, y = 4.75, label = "HUL: one into two", fontface = "bold", size = 4, colour = pal$ink) +
  annotate("text", x = 3.85, y = 1.0, label = "1 share of EACH new company per Vedanta share", size = 3.1, colour = pal$sub) +
  annotate("text", x = 10.1, y = 1.0, label = "1 KWIL share per HUL share", size = 3.1, colour = pal$sub) +
  annotate("segment", x = 8.1, xend = 8.1, y = 0.8, yend = 5, colour = "#dddddd") +
  scale_fill_identity() + scale_colour_identity() +
  coord_cartesian(xlim = c(0, 12), ylim = c(0.7, 5.1)) +
  theme_void() + theme(plot.background = element_rect(fill = pal$panel, colour = NA))
save_fig(p, "fig2_group_structure", 7.5, 3.3)
