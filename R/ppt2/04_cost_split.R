# How a holder's original cost is split across the companies (net-worth basis), %
source("R/ppt2/00_setup.R")
ca <- read_csv("data/cost_apportionment.csv", show_col_types = FALSE) |>
  mutate(company = recode(company, HUL = "HUL", KWIL = "Kwality Wall's"),
         panel = ifelse(group == "Vedanta", "Vedanta: 1 cost split 5 ways", "HUL: 1 cost split 2 ways"),
         panel = factor(panel, levels = c("Vedanta: 1 cost split 5 ways", "HUL: 1 cost split 2 ways")),
         company = factor(company, levels = rev(c("Vedanta Ltd", "Oil & Gas", "Power", "Aluminium", "Iron & Steel", "HUL", "Kwality Wall's"))))
cols <- c(ved_cols, "HUL" = pal$hul, "Kwality Wall's" = pal$kwil)
p <- ggplot(ca, aes(cost_share_pct, company, fill = company)) +
  geom_col(width = 0.66) +
  geom_text(aes(label = sprintf("%.2f%%", cost_share_pct)), hjust = -0.12, family = FONT, fontface = "bold", size = 4.3, colour = pal$ink) +
  facet_grid(panel ~ ., scales = "free_y", space = "free_y") +
  scale_fill_manual(values = cols) +
  scale_x_continuous(limits = c(0, 122), breaks = seq(0, 100, 25), labels = function(x) paste0(x, "%"), expand = c(0, 0)) +
  labs(x = "Share of the original cost", y = NULL) +
  theme_case(15) +
  theme(panel.grid.major.y = element_blank(), panel.grid.major.x = element_line(colour = pal$grid, linewidth = 0.45),
        strip.text.y = element_text(angle = 0, hjust = 0, face = "bold", colour = pal$ink, size = 12.5),
        strip.placement = "outside", panel.spacing = unit(10, "pt"))
p <- p + theme(strip.text.y = element_blank())
save_case(p, "case_cost_split", 6.2, 4.0)
