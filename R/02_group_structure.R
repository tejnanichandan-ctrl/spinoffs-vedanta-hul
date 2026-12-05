# Figure 2: Group structure after each demerger, with the full legal names of every company.
# Names: Mint (Mumbai) 21 Apr 2026 p. 11; NSE listing circular (11 Jun 2026); Upstox (15 Jun 2026).
source("R/00_setup.R")

kids <- data.frame(
  x = c(1.35, 3.85, 6.35, 8.85), y = 2.05,
  name = c("Vedanta Aluminium\nMetal Ltd", "Vedanta Oil and\nGas Ltd", "Vedanta Power\nLtd", "Vedanta Iron and\nSteel Ltd"),
  old  = c("aluminium", "oil & gas · formerly\nMalco Energy Ltd", "merchant power · formerly\nTalwandi Sabo Power Ltd", "iron ore & steel"),
  fill = c(pal$mustard, pal$brown, pal$blue, pal$green),
  txt  = c(pal$ink, "white", "white", "white")
)
p <- ggplot() +
  headline("One into five, one into two", "Who owns what after each demerger (1 new share for every 1 parent share)", x = 0.25, y_top = 5.55) +
  # Vedanta
  coral_box(0.25, 4.5, "VEDANTA", w = 1.6) +
  annotate("tile", x = 5.1, y = 3.6, width = 7.6, height = 0.75, fill = pal$crimson) +
  annotate("text", x = 5.1, y = 3.6, label = "Vedanta Ltd\n(keeps zinc through Hindustan Zinc, silver, base metals)", colour = "white",
           family = FONTH, fontface = "bold", size = 3.15, lineheight = 0.95) +
  geom_segment(data = kids, aes(x = 5.1, y = 3.22, xend = x, yend = 2.62), colour = pal$ink, linewidth = 0.45) +
  geom_tile(data = kids, aes(x, y, fill = fill), width = 2.35, height = 1.05) +
  geom_text(data = kids, aes(x, y, label = name, colour = txt), family = FONTH, fontface = "bold", size = 3.0, lineheight = 0.95) +
  geom_text(data = kids, aes(x, 1.27, label = old), family = FONT, size = 2.55, colour = pal$sub, lineheight = 0.95, vjust = 1) +
  # divider
  annotate("segment", x = 10.45, xend = 10.45, y = 0.45, yend = 4.5, colour = pal$grid, linetype = "dotted", linewidth = 0.6) +
  # HUL
  coral_box(11.0, 4.5, "HUL", w = 1.0) +
  annotate("tile", x = 12.55, y = 3.6, width = 3.1, height = 0.75, fill = pal$crimson) +
  annotate("text", x = 12.55, y = 3.6, label = "Hindustan Unilever Ltd\n(keeps all other FMCG)", colour = "white",
           family = FONTH, fontface = "bold", size = 3.15, lineheight = 0.95) +
  annotate("segment", x = 12.55, xend = 12.55, y = 3.22, yend = 2.62, colour = pal$ink, linewidth = 0.45) +
  annotate("tile", x = 12.55, y = 2.05, width = 3.1, height = 1.05, fill = pal$mustard) +
  annotate("text", x = 12.55, y = 2.05, label = "Kwality Wall's\n(India) Ltd", colour = pal$ink, family = FONTH, fontface = "bold", size = 3.0, lineheight = 0.95) +
  annotate("text", x = 12.55, y = 1.27, label = "ice cream: Kwality Wall's,\nCornetto, Magnum", family = FONT, size = 2.55, colour = pal$sub, lineheight = 0.95, vjust = 1) +
  source_line(x = 0.25, txt = "Source: Mint (Mumbai), 21 Apr 2026, p. 11; NSE listing notice (11 Jun 2026); Business Today (2 Dec 2025).", y = 0.05) +
  scale_fill_identity() + scale_colour_identity() +
  coord_cartesian(xlim = c(0.2, 14.2), ylim = c(0, 5.6), expand = FALSE, clip = "off") +
  theme_mint_void()
save_fig(p, "fig2_group_structure", 7.5, 3.35)
