# Figure 10 (Working 2): Vedanta Resources' gross debt, the pressure behind the demerger plan
source("R/00_setup.R")
d <- read_csv("data/vrl_debt.csv", show_col_types = FALSE) |> mutate(label = factor(label, levels = label))
p <- ggplot(d, aes(label, gross_debt_usd_bn)) +
  geom_col(width = 0.55, fill = pal$brown) +
  geom_text(aes(label = paste0("$", gross_debt_usd_bn, " bn")), vjust = -0.6, family = FONTH, fontface = "bold", size = 4) +
  annotate("rect", xmin = 4.55, xmax = 6.75, ymin = 1.55, ymax = 10.4, fill = "white") +
  annotate("text", x = 4.65, y = 10.1, hjust = 0, vjust = 1, family = FONTH, fontface = "bold", size = 3.1, colour = pal$coral, label = "THE PRESSURE") +
  annotate("text", x = 4.65, y = 9.2, hjust = 0, vjust = 1, family = FONT, size = 2.75, colour = pal$ink, lineheight = 1.05,
           label = "Oct 2023: $3.6 bn due in FY25,\nincluding $2.2 bn of bonds\n\nJan 2024: bondholders agree\nto push back four bonds\n($1 bn, $1 bn, $1.2 bn, $0.6 bn)\n\nDebt cut by about half\nfrom Mar 2022 to Jun 2025") +
  scale_x_discrete(expand = expansion(add = c(0.6, 2.4))) +
  scale_y_continuous(limits = c(0, 11.4), breaks = seq(0, 10, 2.5), expand = c(0, 0)) +
  labs(title = "The debt behind the split",
       subtitle = "Gross debt of Vedanta Resources Ltd, the UK parent of Vedanta Ltd (US$ billion)",
       x = NULL, y = NULL,
       caption = "Vedanta Resources pays its debt mainly from dividends and fees it receives from Vedanta Ltd.\nSource: Business Standard (31 May 2023; 2 Oct 2023; 9 Feb 2024; 26 Oct 2025); Mining.com (Jan 2024).") +
  theme_mint(grid = "y") + theme(axis.text.x = element_text(colour = pal$ink, face = "bold"))
save_fig(p, "fig10_vrl_debt", 7.5, 3.2)
