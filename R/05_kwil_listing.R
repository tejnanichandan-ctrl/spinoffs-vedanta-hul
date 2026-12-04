# Figure 5: Kwality Wall's listing vs reference price, plus HUL after the demerger (newspaper style)
source("R/00_setup.R")

k <- read_csv("data/kwil_listing.csv", show_col_types = FALSE) |> mutate(measure = factor(measure, levels = rev(measure)))
h <- read_csv("data/hul_post_demerger.csv", show_col_types = FALSE)
disc <- (k$value_inr[2] - k$value_inr[1]) / k$value_inr[1] * 100

p <- ggplot(k, aes(value_inr, measure, fill = measure)) +
  geom_col(width = 0.55) +
  geom_text(aes(label = inr(value_inr)), hjust = -0.15, fontface = "bold", size = 4, family = "Roboto") +
  annotate("text", x = 60, y = 1.5, label = sprintf("%.1f%%", disc), fontface = "bold", size = 9, colour = pal$blue, family = "Roboto") +
  annotate("text", x = 60, y = 1.05, label = "below the reference price\non day one", size = 3.2, colour = pal$sub, lineheight = 0.9, family = "Roboto") +
  scale_fill_manual(values = c(pal$blue, pal$grey), guide = "none") +
  scale_x_continuous(limits = c(0, 80), breaks = seq(0, 40, 10), expand = c(0, 0)) +
  labs(title = "Ice cream lost its chill on debut",
       subtitle = "Kwality Wall's (India) on the NSE, 16 February 2026 (₹ per share)",
       x = NULL, y = NULL,
       caption = sprintf("HUL after the demerger: share %+.2f%% on record date (5 Dec 2025); sales %+.2f%% in Q1 FY27.\nSource: Capital Market (2–15 Mar 2026; 31 Aug–13 Sep 2026); Business Standard (5 Dec 2025).",
                         h$value_pct[1], h$value_pct[2])) +
  theme_mint()
save_fig(p, "fig5_kwil_listing", 7.5, 2.9)
