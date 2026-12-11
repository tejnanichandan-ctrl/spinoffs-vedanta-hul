# Vedanta Resources (UK parent) gross debt, US$ bn
source("R/ppt2/00_setup.R")
d <- read_csv("data/vrl_debt.csv", show_col_types = FALSE) |> mutate(label = factor(label, levels = label))
p <- ggplot(d, aes(label, gross_debt_usd_bn)) +
  geom_col(width = 0.58, fill = pal$ved) +
  geom_text(aes(label = paste0("$", gross_debt_usd_bn, "bn")), vjust = -0.5, family = FONT, fontface = "bold", size = 4.6, colour = pal$ink) +
  annotate("segment", x = 1.3, xend = 3.75, y = 10.9, yend = 6.2, colour = pal$ink, linewidth = 0.7,
           arrow = arrow(length = unit(0.22, "cm"), type = "closed")) +
  annotate("label", x = 2.55, y = 9.8, label = "−50% in 3 years", family = FONT, fontface = "bold", size = 4.2,
           fill = pal$ink, colour = "white", label.size = 0, label.padding = unit(0.3, "lines")) +
  scale_y_continuous(limits = c(0, 12), breaks = seq(0, 12, 3), labels = function(x) paste0("$", x, "bn"), expand = c(0, 0)) +
  labs(x = NULL, y = "Gross debt") +
  theme_case(15)
save_case(p, "case_vrl_debt", 8.0, 3.3)
