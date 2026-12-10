# PPT chart: each Vedanta company's share of BOOK value (the cost split) next to its share of
# MARKET value on listing day (15 Jun 2026). A plain grouped bar chart with both axes, axis titles
# and gridlines, so the gap between the two measures can be read off the scale.
source("R/ppt/00_ppt_setup.R")
ca <- read_csv("data/cost_apportionment.csv", show_col_types = FALSE) |> filter(group == "Vedanta")
vp <- read_csv("data/vedanta_value_per_share.csv", show_col_types = FALSE) |> filter(stage == "After")

d <- ca |> select(company, `Book value (cost split)` = cost_share_pct) |>
  left_join(vp |> transmute(company = component,
                            `Market value (15 Jun 2026)` = value_inr / sum(value_inr) * 100), by = "company") |>
  pivot_longer(-company, names_to = "measure", values_to = "pct") |>
  mutate(company = factor(company, levels = c("Aluminium", "Vedanta Ltd", "Oil & Gas", "Power", "Iron & Steel")),
         measure = factor(measure, levels = c("Book value (cost split)", "Market value (15 Jun 2026)")))

p <- ggplot(d, aes(company, pct, fill = measure)) +
  geom_col(position = position_dodge(width = 0.74), width = 0.68, colour = "white", linewidth = 0.6) +
  geom_text(aes(label = sprintf("%.1f", pct)), position = position_dodge(width = 0.74),
            vjust = -0.45, family = HEAD, fontface = "bold", size = 3.7, colour = ppt$ink) +
  scale_fill_manual(values = c("Book value (cost split)" = "#B8BDC4", "Market value (15 Jun 2026)" = "#3F7D1C")) +
  scale_y_continuous(limits = c(0, 62), breaks = seq(0, 60, 10), expand = c(0, 0)) +
  labs(x = "Company after the demerger", y = "Share of total (%)") +
  theme_ppt(14) +
  theme(panel.grid.major.y = element_line(colour = ppt$grid, linewidth = 0.5),
        axis.line = element_line(colour = ppt$ink, linewidth = 0.6),
        axis.ticks = element_line(colour = ppt$ink, linewidth = 0.5),
        axis.ticks.length = unit(4, "pt"),
        axis.title = element_text(family = HEAD, face = "bold", colour = ppt$sub, size = 12),
        axis.title.x = element_text(margin = margin(t = 6)),
        axis.title.y = element_text(margin = margin(r = 6)),
        axis.text.x = element_text(colour = ppt$ink, face = "bold", size = 12.5),
        legend.position = "top", legend.justification = "left", legend.title = element_blank(),
        legend.text = element_text(size = 12.5, colour = ppt$ink), legend.key.size = unit(12, "pt"),
        legend.margin = margin(0, 0, 0, 0))
save_ppt(p, "ppt_book_market_bars", 7.4, 3.3)
