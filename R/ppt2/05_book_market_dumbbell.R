# Book value share (cost split) vs market value share on listing day, by Vedanta company
source("R/ppt2/00_setup.R")
ca <- read_csv("data/cost_apportionment.csv", show_col_types = FALSE) |> filter(group == "Vedanta")
vp <- read_csv("data/vedanta_value_per_share.csv", show_col_types = FALSE) |> filter(stage == "After")
d <- ca |> transmute(company, book = cost_share_pct) |>
  left_join(vp |> transmute(company = component, market = value_inr / sum(value_inr) * 100), by = "company") |>
  mutate(company = factor(company, levels = rev(c("Aluminium", "Vedanta Ltd", "Oil & Gas", "Power", "Iron & Steel"))),
         up = market > book)
p <- ggplot(d, aes(y = company)) +
  geom_segment(aes(x = book, xend = market, yend = company, colour = up), linewidth = 2.2,
               arrow = arrow(length = unit(0.24, "cm"), type = "closed")) +
  geom_point(aes(x = book), size = 5, colour = pal$grey) +
  geom_text(aes(x = book, label = sprintf("%.1f", book)), vjust = -1.15, family = FONT, size = 4, colour = pal$sub) +
  geom_text(aes(x = market, label = sprintf("%.1f", market)), vjust = -1.15, family = FONT, fontface = "bold", size = 4.3, colour = pal$ink) +
  scale_colour_manual(values = c(`TRUE` = pal$ved, `FALSE` = "#B5503C")) +
  scale_x_continuous(limits = c(0, 62), breaks = seq(0, 60, 10), labels = function(x) paste0(x, "%"), expand = c(0, 0)) +
  labs(x = "Share of the Vedanta total (%)", y = NULL) +
  theme_case(15) +
  theme(panel.grid.major.y = element_blank(), panel.grid.major.x = element_line(colour = pal$grid, linewidth = 0.45),
        axis.text.y = element_text(face = "bold"), axis.title.x = element_text(size = 12))
save_case(p, "case_book_market", 7.6, 3.9)
