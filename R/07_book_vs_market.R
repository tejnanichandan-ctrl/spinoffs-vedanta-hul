# Figure 7: Book value (cost share) versus market value (listing price) of Vedanta's new companies.
# Two measures on different scales, so two panels instead of a dual axis.
source("R/00_setup.R")

ca <- read_csv("data/cost_apportionment.csv", show_col_types = FALSE) |> filter(group == "Vedanta", company != "Vedanta Ltd")
vp <- read_csv("data/vedanta_value_per_share.csv", show_col_types = FALSE) |> filter(stage == "After", component != "Vedanta Ltd")
lv <- c("Aluminium", "Oil & Gas", "Power", "Iron & Steel")
d <- rbind(
  data.frame(panel = "Share of cost (book value, %)", company = ca$company, value = ca$cost_share_pct,
             label = paste0(formatC(ca$cost_share_pct, format = "f", digits = 2), "%")),
  data.frame(panel = "Listing price on NSE (\u20b9)", company = vp$component, value = vp$value_inr,
             label = paste0("\u20b9", format(vp$value_inr, drop0trailing = TRUE, trim = TRUE)))
) |> mutate(company = factor(company, levels = rev(lv)),
            panel = factor(panel, levels = c("Share of cost (book value, %)", "Listing price on NSE (\u20b9)")))

p <- ggplot(d, aes(value, company, fill = company)) +
  geom_col(width = 0.55) +
  geom_text(aes(label = label), hjust = -0.15, size = 3.2) +
  facet_wrap(~panel, scales = "free_x") +
  scale_x_continuous(expand = expansion(mult = c(0, 0.3))) +
  scale_fill_manual(values = company_cols, guide = "none") +
  labs(x = NULL, y = NULL) +
  theme_report() + theme(strip.text = element_text(face = "bold", colour = pal$ink, size = 10))
save_fig(p, "fig7_book_vs_market", 7.5, 2.7)
