# Figure 3: Timeline of the two demergers (ordered steps, not to scale)
source("R/00_setup.R")

tl <- read_csv("data/timeline.csv", show_col_types = FALSE) |>
  group_by(company) |>
  mutate(x = (order - 1) / (max(order) - 1) * 5,
         y = ifelse(company == "Vedanta", 1, 0)) |>
  ungroup() |>
  mutate(event = vapply(event, function(e) paste(strwrap(e, 13), collapse = "\n"), ""))

p <- ggplot(tl, aes(x, y)) +
  geom_segment(data = data.frame(y = c(0, 1)), aes(x = 0, xend = 5, y = y, yend = y), colour = "#cccccc", linewidth = 1) +
  geom_point(aes(colour = company), size = 3.5, stroke = 1.2, shape = 21, fill = NA) +
  geom_point(aes(fill = company), size = 3.2, shape = 21, colour = "white", stroke = 1) +
  geom_text(aes(label = date_label), nudge_y = 0.2, fontface = "bold", size = 3.0, colour = pal$ink) +
  geom_text(aes(label = event), nudge_y = -0.25, size = 2.8, colour = pal$sub, lineheight = 0.85, vjust = 1) +
  annotate("text", x = -0.55, y = c(1.38, 0.38), label = c("Vedanta", "HUL"), hjust = 0, fontface = "bold", size = 3.8) +
  scale_fill_manual(values = c(Vedanta = pal$blue, HUL = pal$orange), guide = "none") +
  scale_colour_manual(values = c(Vedanta = pal$blue, HUL = pal$orange), guide = "none") +
  coord_cartesian(xlim = c(-0.6, 5.5), ylim = c(-0.7, 1.45)) +
  theme_void() + theme(plot.background = element_rect(fill = "white", colour = NA))
save_fig(p, "fig3_timeline", 7.5, 3.3)
