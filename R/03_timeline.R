# Figure 3a and 3b: separate timeline for each demerger (ordered steps, not to scale)
source("R/00_setup.R")

tl <- read_csv("data/timeline.csv", show_col_types = FALSE)

draw_tl <- function(co, title, sub, colour, src, file) {
  d <- tl |> filter(company == co) |> mutate(x = order)
  n <- nrow(d)
  d$event <- vapply(d$event, function(e) paste(strwrap(e, 14), collapse = "\n"), "")
  d$year <- sub(".* ", "", d$date_label); d$day <- sub(" [0-9]{4}$", "", d$date_label)
  p <- ggplot(d, aes(x, 1)) +
    headline(title, sub, x = 0.45, y_top = 2.62) +
    annotate("segment", x = 0.75, xend = n + 0.25, y = 1, yend = 1, colour = pal$ink, linewidth = 0.6) +
    geom_segment(aes(xend = x, y = 1, yend = 1.32), colour = pal$grid, linetype = "dotted") +
    geom_point(size = 4.2, colour = colour) +
    geom_point(size = 1.6, colour = "white") +
    geom_text(aes(y = 1.62, label = day), family = FONTH, fontface = "bold", size = 3.6, colour = pal$ink) +
    geom_text(aes(y = 1.42, label = year), family = FONT, size = 2.9, colour = pal$sub) +
    geom_text(aes(y = 0.78, label = event), family = FONT, size = 2.9, colour = pal$ink, lineheight = 0.95, vjust = 1) +
    annotate("text", x = n + 0.4, y = 1, label = "›", size = 7, colour = pal$ink, family = FONT) +
    source_line(src, x = 0.45, y = -0.08) +
    coord_cartesian(xlim = c(0.45, n + 0.55), ylim = c(-0.1, 2.65), expand = FALSE, clip = "off") +
    theme_mint_void()
  save_fig(p, file, 7.5, 2.35)
}

draw_tl("Vedanta", "Vedanta: three years from plan to listing",
        "Key dates in Vedanta Ltd's demerger into five listed companies (steps in order, not to scale)", pal$crimson,
        "Source: Business Standard (29 Sep 2023); Moneylife (21 Apr 2026); Mint (Mumbai), 21 Apr 2026, p. 11; Outlook Business (15 Jun 2026).",
        "fig3a_timeline_vedanta")
draw_tl("HUL", "HUL: from Unilever's decision to Magnum's open offer",
        "Key dates in the separation of HUL's ice-cream business (steps in order, not to scale)", pal$mustard,
        "Source: FoodNavigator (19 Mar 2024); Upstox (26 Nov 2024); Business Today (2 Dec 2025); Angel One (2026); The Week (17 Apr 2026); BSE.",
        "fig3b_timeline_hul")
