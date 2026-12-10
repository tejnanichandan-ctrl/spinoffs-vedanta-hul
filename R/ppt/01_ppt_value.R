# PPT chart: one Vedanta share before, on the ex-date, and after all five listed (₹ per original share)
source("R/ppt/00_ppt_setup.R")
v <- read_csv("data/vedanta_value_per_share.csv", show_col_types = FALSE)
after <- v |> filter(stage == "After") |>
  mutate(component = factor(component, levels = rev(c("Vedanta Ltd", "Aluminium", "Power", "Oil & Gas", "Iron & Steel")))) |>
  arrange(desc(component)) |> mutate(top = cumsum(value_inr), mid = top - value_inr / 2, x = "After listing\n15 Jun")
before <- 787.50; exd <- 271.55; tot <- sum(after$value_inr)
labs_df <- after |> mutate(lab = paste0(component, "  ", rs(value_inr)),
                           ylab = c(150, 560, 760, 850, 935))  # spread so small slices stay readable
xs <- c("Before\n17 Apr", "Ex-date\n30 Apr", "After listing\n15 Jun")
p <- ggplot() +
  geom_hline(yintercept = before, colour = ppt$grey, linetype = "dashed", linewidth = 0.5) +
  geom_col(aes(x = factor(xs[1], xs), y = before), fill = ppt$grey, width = 0.55) +
  geom_col(aes(x = factor(xs[2], xs), y = exd), fill = ppt$ved, width = 0.55, alpha = 0.55) +
  geom_col(data = after, aes(x = factor(xs[3], xs), y = value_inr, fill = component), width = 0.55, colour = "white", linewidth = 0.6) +
  annotate("text", x = 1:3, y = c(before, exd, tot) + 45, label = rs(c(before, exd, tot)), family = HEAD, fontface = "bold", size = 6.2, colour = ppt$ink) +
  geom_segment(data = labs_df, aes(x = 3.29, xend = 3.42, y = mid, yend = ylab, colour = component), linewidth = 0.6) +
  geom_text(data = labs_df, aes(x = 3.45, y = ylab, label = lab, colour = component), hjust = 0, family = HEAD, fontface = "bold", size = 4.3) +
  annotate("label", x = 2.25, y = 880, label = "+18.5% vs before", family = HEAD, fontface = "bold", size = 5.2,
           fill = ppt$alu, colour = "white", label.size = 0, label.padding = unit(0.35, "lines")) +
  annotate("text", x = 2, y = exd / 2, label = "4 businesses\nleave as\nnew shares", family = BODY, size = 3.8, colour = "white", lineheight = 0.9) +
  scale_fill_manual(values = ved_cols) + scale_colour_manual(values = ved_cols) +
  scale_y_continuous(limits = c(0, 1060), expand = c(0, 0)) +
  scale_x_discrete(expand = expansion(add = c(0.45, 1.25))) +
  coord_cartesian(clip = "off") +
  theme_ppt() + theme(axis.text.y = element_blank(), axis.text.x = element_text(family = HEAD, face = "bold", colour = ppt$ink, size = 13))
save_ppt(p, "ppt_value", 8.3, 3.7)
