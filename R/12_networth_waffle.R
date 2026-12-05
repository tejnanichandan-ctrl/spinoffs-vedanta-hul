# Figure 12 (Working 1): how every ₹100 of a shareholder's cost is divided (net-worth basis)
source("R/00_setup.R")
lv <- c("Vedanta Ltd", "Oil & Gas", "Power", "Aluminium", "Iron & Steel")
pct <- c(52.34, 21.49, 12.23, 7.15, 6.79)
sq <- c(52, 22, 12, 7, 7)  # rounded so the squares add to 100 (Oil & Gas 21.49 shown as 22)
g <- expand.grid(col = 1:20, row = 1:5)
g <- g[order(g$col, -g$row), ]
g$company <- factor(rep(lv, sq), levels = lv)
g$x <- g$col * 0.42; g$y <- g$row * 0.42
leg <- data.frame(company = lv, pct = pct, y = 2.05 - (0:4) * 0.36)
p <- ggplot() +
  headline("Where every ₹100 of your Vedanta cost went", "Each square = ₹1 of the price you originally paid; split by net worth (book value)", x = 0.2, y_top = 3.55) +
  geom_tile(data = g, aes(x, y, fill = company), width = 0.36, height = 0.36) +
  geom_tile(data = leg, aes(9.35, y, fill = company), width = 0.24, height = 0.24) +
  geom_text(data = leg, aes(9.6, y, label = sprintf("%s  %.2f%%", company, pct)), hjust = 0, family = FONTH, fontface = "bold", size = 3.3, colour = pal$ink) +
  scale_fill_manual(values = company_cols, guide = "none") +
  source_line("Squares are rounded to whole rupees. Source: Business Today (27 May 2026); Fyers notice (May 2026).", x = 0.2, y = -0.05) +
  coord_cartesian(xlim = c(0.15, 12.5), ylim = c(-0.1, 3.6), expand = FALSE, clip = "off") +
  theme_mint_void()
save_fig(p, "fig12_networth_waffle", 7.5, 2.6)
