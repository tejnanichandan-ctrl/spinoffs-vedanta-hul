# Figure 4: Value of one Vedanta share before and after the demerger (Mint style)
source("R/00_setup.R")

v <- read_csv("data/vedanta_value_per_share.csv", show_col_types = FALSE)
lv <- c("Vedanta Ltd", "Aluminium", "Oil & Gas", "Power", "Iron & Steel")
before <- v |> filter(stage == "Before")
after  <- v |> filter(stage == "After") |> mutate(component = factor(component, levels = rev(lv)))
total_after <- sum(after$value_inr)
change <- (total_after - before$value_inr) / before$value_inr * 100

lab_before <- "Before\n17 Apr 2026"; lab_after <- "After listing\n15 Jun 2026"
p <- ggplot() +
  geom_col(data = before, aes(x = value_inr, y = lab_before), fill = pal$grey, width = 0.62) +
  geom_col(data = after, aes(x = value_inr, y = lab_after, fill = component), width = 0.62, colour = pal$panel, linewidth = 0.8) +
  annotate("text", x = before$value_inr + 14, y = lab_before, label = inr(before$value_inr), hjust = 0, family = FONTH, fontface = "bold", size = 4.2) +
  annotate("text", x = total_after + 14, y = lab_after, hjust = 0, family = FONTH, fontface = "bold", size = 4.2,
           label = enc2utf8(paste0(inr(total_after), sprintf("  (%+.1f%%)", change)))) +
  scale_fill_manual(values = company_cols, breaks = lv,
                    labels = function(x) paste(x, inr(after$value_inr[match(x, after$component)], 1))) +
  scale_y_discrete(limits = c(lab_after, lab_before)) +
  scale_x_continuous(limits = c(0, 1250), breaks = seq(0, 1000, 250), expand = c(0, 0)) +
  labs(title = "One share became five, and was worth more",
       subtitle = "Value of one original Vedanta share (₹), adding up all five companies after listing",
       x = NULL, y = NULL,
       caption = "Prices are seven weeks apart, so part of the change is general market movement.\nSource: Capital Market (27 Apr–10 May 2026); NewsBytes (15 Jun 2026); Mint (Mumbai), 16 Jun 2026, p. 4.") +
  theme_mint() + theme(axis.text.y = element_text(colour = pal$ink, face = "bold")) + guides(fill = guide_legend(nrow = 1))
save_fig(p, "fig4_vedanta_value", 7.5, 3.3)
