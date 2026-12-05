# Figure 8: Three lessons from the two cases, each shown as a small picture with real numbers.
source("R/00_setup.R")

# ---- Lesson 1: value moved, it did not vanish (₹ per original Vedanta share)
v1 <- data.frame(x = c(0.6, 1.35, 2.1), lab = c("17 Apr\nbefore", "30 Apr\nex-date", "15 Jun\nall five"),
                 val = c(787.50, 271.55, 933.00))
sc <- 1.85 / 933                      # rupees -> plot height
stack <- data.frame(name = c("Vedanta Ltd", "Aluminium", "Oil & Gas", "Power", "Iron & Steel"),
                    val = c(311.20, 522.00, 38.00, 41.80, 20.00))
stack$top <- cumsum(stack$val) * sc + 0.55; stack$bot <- c(0.55, head(stack$top, -1))
stack$fill <- unname(company_cols[stack$name])

# ---- Lesson 2: same law, different reasons (filled dot = yes)
rows <- c("Own board's plan", "Unlock value / attract investors", "Debt at the parent group", "Foreign parent's global plan", "New owner + open offer")
m <- data.frame(r = rep(seq_along(rows), 2), co = rep(c("V", "H"), each = 5),
                yes = c(TRUE, TRUE, TRUE, FALSE, FALSE,  FALSE, FALSE, FALSE, TRUE, TRUE))
m$y <- 2.25 - (m$r - 1) * 0.36; m$x <- ifelse(m$co == "V", 7.55, 8.25)

p <- ggplot() +
  # panel cards
  annotate("rect", xmin = c(0.1, 4.25, 8.95), xmax = c(4.05, 8.75, 12.9), ymin = 0.1, ymax = 3.55, fill = "white") +
  # number + title
  annotate("text", x = c(0.3, 4.45, 9.15), y = 3.32, label = c("1", "2", "3"), hjust = 0, vjust = 1, family = FONTH, fontface = "bold", size = 9, colour = pal$coral) +
  annotate("text", x = c(0.85, 5.0, 9.7), y = 3.28, hjust = 0, vjust = 1, family = FONTH, fontface = "bold", size = 3.55, colour = pal$ink, lineheight = 0.92,
           label = c("Value moves,\nit does not vanish", "Same law,\ndifferent reasons", "Book value is not\nmarket value")) +
  # ---- lesson 1 bars
  annotate("rect", xmin = v1$x[1] - 0.27, xmax = v1$x[1] + 0.27, ymin = 0.55, ymax = 0.55 + v1$val[1] * sc, fill = pal$grey) +
  annotate("rect", xmin = v1$x[2] - 0.27, xmax = v1$x[2] + 0.27, ymin = 0.55, ymax = 0.55 + v1$val[2] * sc, fill = pal$crimson) +
  annotate("rect", xmin = v1$x[3] - 0.27, xmax = v1$x[3] + 0.27, ymin = stack$bot, ymax = stack$top, fill = stack$fill, colour = "white", linewidth = 0.3) +
  annotate("text", x = v1$x, y = 0.55 + v1$val * sc + 0.13, label = inr(v1$val), family = FONTH, fontface = "bold", size = 2.75, colour = pal$ink) +
  annotate("text", x = v1$x, y = 0.47, label = v1$lab, vjust = 1, family = FONT, size = 2.35, colour = pal$sub, lineheight = 0.9) +
  annotate("segment", x = 0.25, xend = 2.45, y = 0.55, yend = 0.55, colour = pal$ink, linewidth = 0.4) +
  annotate("text", x = 2.55, y = 1.5, hjust = 0, family = FONT, size = 2.35, colour = pal$ink, lineheight = 0.95,
           label = "The price fell\non the ex-date\nbecause four\nbusinesses left.\nThe same holder\ngot them back\nas new shares.") +
  # ---- lesson 2 dot matrix
  annotate("text", x = 4.45, y = unique(m$y), label = rows, hjust = 0, family = FONT, size = 2.5, colour = pal$ink) +
  annotate("text", x = c(7.55, 8.25), y = 2.58, label = c("Vedanta", "HUL"), family = FONTH, fontface = "bold", size = 2.6, colour = pal$ink) +
  geom_point(data = m, aes(x, y), shape = 21, size = 3.6, stroke = 0.9, colour = ifelse(m$co == "V", pal$crimson, pal$brown),
             fill = ifelse(m$yes, ifelse(m$co == "V", pal$crimson, pal$brown), "white")) +
  annotate("text", x = 4.45, y = 0.32, hjust = 0, family = FONT, fontface = "italic", size = 2.35, colour = pal$sub,
           label = "Both: NCLT scheme, 1:1 shares, tax-neutral") +
  # ---- lesson 3 aluminium book vs market
  annotate("text", x = 9.15, y = 2.42, hjust = 0, family = FONT, size = 2.6, colour = pal$ink, label = "Vedanta Aluminium Metal Ltd") +
  annotate("rect", xmin = 9.15, xmax = 9.15 + 7.15 * 0.058, ymin = 1.78, ymax = 2.18, fill = pal$brown) +
  annotate("rect", xmin = 9.15, xmax = 9.15 + 55.95 * 0.058, ymin = 1.25, ymax = 1.65, fill = pal$mustard) +
  annotate("text", x = 9.15 + 7.15 * 0.058 + 0.1, y = 1.98, hjust = 0, family = FONTH, fontface = "bold", size = 3, colour = pal$ink, label = "7.15% of the cost (book)") +
  annotate("text", x = 9.15 + 55.95 * 0.058 - 0.08, y = 1.45, hjust = 1, family = FONTH, fontface = "bold", size = 3, colour = pal$ink, label = "55.9% of value") +
  annotate("text", x = 9.15, y = 0.95, hjust = 0, vjust = 1, family = FONT, size = 2.45, colour = pal$ink, lineheight = 0.95,
           label = "Cost is split by net worth (book);\nthe market prices future profit.\nSame shares, two very different %") +
  source_line("Source: Capital Market (27 Apr–10 May; 11–24 May 2026); NewsBytes (15 Jun 2026); Business Today (27 May 2026); Sections 2–4 of the essay.", x = 0.1, y = -0.28) +
  coord_cartesian(xlim = c(0.1, 12.9), ylim = c(-0.3, 3.6), expand = FALSE, clip = "off") +
  theme_mint_void()
save_fig(p, "fig8_takeaways", 7.5, 2.75)
