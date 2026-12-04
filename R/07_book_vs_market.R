# Figure 7: Book value (share of cost) vs market value (share of listing-day value).
# Both are percentages of the same total, so they share one axis.
source("R/00_setup.R")

ca <- read_csv("data/cost_apportionment.csv", show_col_types = FALSE) |> filter(group == "Vedanta")
vp <- read_csv("data/vedanta_value_per_share.csv", show_col_types = FALSE) |> filter(stage == "After")
mk <- vp |> mutate(share = value_inr / sum(value_inr) * 100) |> select(company = component, market = share)
d <- ca |> select(company, book = cost_share_pct) |> left_join(mk, by = "company") |>
  tidyr::pivot_longer(c(book, market), names_to = "basis", values_to = "pct") |>
  mutate(basis = factor(ifelse(basis == "book", "Book value (share of cost)", "Market value (share of ₹933 on 15 Jun 2026)"),
                        levels = c("Book value (share of cost)", "Market value (share of ₹933 on 15 Jun 2026)")),
         company = factor(company, levels = rev(c("Aluminium", "Vedanta Ltd", "Oil & Gas", "Power", "Iron & Steel"))))

p <- ggplot(d, aes(pct, company, fill = basis, group = forcats::fct_rev(basis))) +
  geom_col(position = position_dodge(width = 0.75), width = 0.7) +
  geom_text(aes(label = sprintf("%.1f", pct)), position = position_dodge(width = 0.75), hjust = -0.2, size = 3.3, fontface = "bold", family = "Roboto") +
  scale_fill_manual(values = c(pal$navy, pal$blue)) +
  scale_x_continuous(limits = c(0, 66), breaks = seq(0, 60, 20), expand = c(0, 0)) +
  labs(title = "Small in the books, big in the market",
       subtitle = "Each Vedanta company's share of book value vs its share of market value (in %)",
       x = NULL, y = NULL,
       caption = "Source: Business Today (27 May 2026); NewsBytes (15 Jun 2026); group calculations.") +
  theme_mint() + theme(axis.text.y = element_text(colour = pal$ink))
save_fig(p, "fig7_book_vs_market", 7.5, 3.1)
