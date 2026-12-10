# PPT chart: Vedanta Resources' gross debt (US$ bn), the pressure behind the split
source("R/ppt/00_ppt_setup.R")
d <- read_csv("data/vrl_debt.csv", show_col_types = FALSE) |> mutate(label = factor(label, levels = label))
p <- ggplot(d, aes(label, gross_debt_usd_bn)) +
  geom_col(width = 0.62, fill = "#3F7D1C") +
  geom_text(aes(label = paste0("$", gross_debt_usd_bn, "bn")), vjust = -0.5, family = HEAD, fontface = "bold", size = 6, colour = ppt$ink) +
  annotate("curve", x = 1.45, xend = 3.75, y = 10.6, yend = 5.9, curvature = -0.25, colour = ppt$ink, linewidth = 1,
           arrow = arrow(length = unit(0.25, "cm"), type = "closed")) +
  annotate("label", x = 2.6, y = 10.4, label = "−50% in 3 years", family = HEAD, fontface = "bold", size = 4.8,
           fill = ppt$ink, colour = "white", label.size = 0, label.padding = unit(0.3, "lines")) +
  scale_y_continuous(limits = c(0, 11.6), expand = c(0, 0)) +
  theme_ppt() + theme(axis.text.y = element_blank(), axis.text.x = element_text(family = HEAD, face = "bold", colour = ppt$ink, size = 13))
save_ppt(p, "ppt_debt", 8.3, 3.4)
