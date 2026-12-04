# Figure 4: Value of one Vedanta share before and after the demerger
source("R/00_setup.R")

v <- read_csv("data/vedanta_value_per_share.csv", show_col_types = FALSE)
before <- v |> filter(stage == "Before")
after  <- v |> filter(stage == "After") |>
  mutate(component = factor(component, levels = c("Iron & Steel", "Oil & Gas", "Power", "Aluminium", "Vedanta Ltd")))
total_after <- sum(after$value_inr)
change <- (total_after - before$value_inr) / before$value_inr * 100

lab_before <- "Before\n(17 Apr 2026)"; lab_after <- "After: 5 companies\n(15 Jun 2026)"
p <- ggplot() +
  geom_col(data = before, aes(x = value_inr, y = lab_before), fill = pal$grey, width = 0.55) +
  geom_col(data = after, aes(x = value_inr, y = lab_after, fill = component), width = 0.55, colour = "white", linewidth = 0.5) +
  annotate("text", x = before$value_inr + 12, y = lab_before, label = inr(before$value_inr), hjust = 0, fontface = "bold", size = 3.6) +
  annotate("text", x = total_after + 12, y = lab_after, hjust = 0, fontface = "bold", size = 3.6,
           label = enc2utf8(paste0(inr(total_after), sprintf("  (%+.1f%%)", change)))) +
  scale_fill_manual(values = company_cols, breaks = c("Vedanta Ltd", "Aluminium", "Power", "Oil & Gas", "Iron & Steel"),
                    labels = function(x) paste(x, inr(after$value_inr[match(x, after$component)], 1))) +
  scale_y_discrete(limits = c(lab_after, lab_before)) +
  scale_x_continuous(limits = c(0, 1250), breaks = seq(0, 1000, 250), expand = c(0, 0)) +
  labs(x = "Value per original Vedanta share (\u20b9)", y = NULL) +
  theme_report() + guides(fill = guide_legend(nrow = 2))
save_fig(p, "fig4_vedanta_value", 7.5, 2.8)
