# Figure 6: Apportionment of the original cost of acquisition (book-value basis)
source("R/00_setup.R")

ca <- read_csv("data/cost_apportionment.csv", show_col_types = FALSE) |>
  mutate(company = factor(company, levels = rev(c("Vedanta Ltd", "Oil & Gas", "Power", "Aluminium", "Iron & Steel", "HUL", "KWIL"))),
         group = factor(group, levels = c("HUL", "Vedanta")),
         inside = ifelse(cost_share_pct > 10, paste0(cost_share_pct, "%"), ""))

p <- ggplot(ca, aes(cost_share_pct, group, fill = company)) +
  geom_col(width = 0.55, colour = "white", linewidth = 0.5) +
  geom_text(aes(label = inside, colour = company %in% c("Vedanta Ltd", "HUL")), position = position_stack(vjust = 0.5),
            fontface = "bold", size = 3.2, show.legend = FALSE) +
  annotate("text", x = 101, y = "HUL", label = "KWIL 1.91%", hjust = 0, size = 3.1) +
  scale_colour_manual(values = c(`TRUE` = "white", `FALSE` = pal$ink)) +
  scale_fill_manual(values = company_cols, breaks = c("Vedanta Ltd", "Oil & Gas", "Power", "Aluminium", "Iron & Steel", "KWIL"),
                    labels = function(x) paste0(x, " ", ca$cost_share_pct[match(x, ca$company)], "%")) +
  scale_x_continuous(limits = c(0, 115), breaks = seq(0, 100, 25), expand = c(0, 0)) +
  labs(x = "Share of original cost of acquisition (%)", y = NULL) +
  theme_report() + theme(axis.text.y = element_text(face = "bold", colour = pal$ink)) +
  guides(fill = guide_legend(nrow = 2))
save_fig(p, "fig6_cost_apportionment", 7.5, 2.6)
