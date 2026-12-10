# PPT chart: slope from each company's share of BOOK value (cost split) to its share of MARKET value
source("R/ppt/00_ppt_setup.R")
ca <- read_csv("data/cost_apportionment.csv", show_col_types = FALSE) |> filter(group == "Vedanta")
vp <- read_csv("data/vedanta_value_per_share.csv", show_col_types = FALSE) |> filter(stage == "After")
d <- ca |> select(company, book = cost_share_pct) |>
  left_join(vp |> transmute(company = component, market = value_inr / sum(value_inr) * 100), by = "company") |>
  mutate(hi = company == "Aluminium")
ly <- c("Vedanta Ltd" = 52.34, "Oil & Gas" = 21.49, "Power" = 14.5, "Aluminium" = 8.6, "Iron & Steel" = 2.8)   # spread the labels near 7-12%
lab_l <- d |> mutate(yl = ly[company])
ry <- c("Aluminium" = 55.95, "Vedanta Ltd" = 33.35, "Power" = 10.5, "Oil & Gas" = 5.6, "Iron & Steel" = 0.7)  # and the three near 2-4%
lab_r <- d |> mutate(yr = ry[company])
p <- ggplot(d) +
  geom_segment(aes(x = 1, xend = 2, y = book, yend = market, colour = company, linewidth = hi), lineend = "round") +
  geom_point(aes(1, book, colour = company), size = 4) + geom_point(aes(2, market, colour = company), size = 4) +
  geom_segment(data = lab_l, aes(x = 0.97, xend = 1, y = yl, yend = book, colour = company), linewidth = 0.4) +
  geom_segment(data = lab_r, aes(x = 2, xend = 2.03, y = market, yend = yr, colour = company), linewidth = 0.4) +
  geom_text(data = lab_l, aes(0.95, yl, label = paste0(company, "  ", sprintf("%.1f%%", book)), colour = company), hjust = 1, family = HEAD, fontface = "bold", size = 4) +
  geom_text(data = lab_r, aes(2.05, yr, label = paste0(sprintf("%.1f%%", market), "  ", company), colour = company), hjust = 0, family = HEAD, fontface = "bold", size = 4) +
  annotate("text", x = c(1, 2), y = 63, label = c("SHARE OF BOOK VALUE", "SHARE OF MARKET VALUE"), family = HEAD, fontface = "bold", size = 3.8, colour = ppt$sub) +
  scale_colour_manual(values = ved_cols) + scale_linewidth_manual(values = c(`TRUE` = 2.6, `FALSE` = 1)) +
  scale_x_continuous(limits = c(0.25, 2.75)) + scale_y_continuous(limits = c(-1, 65)) +
  coord_cartesian(clip = "off") + theme_ppt() + theme(axis.text = element_blank())
save_ppt(p, "ppt_slope", 8.3, 3.1)
