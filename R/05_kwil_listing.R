# Figure 5: Kwality Wall's listing vs reference price, plus HUL after the demerger (Mint style)
source("R/00_setup.R")

k <- read_csv("data/kwil_listing.csv", show_col_types = FALSE) |> mutate(measure = factor(measure, levels = rev(measure)))
h <- read_csv("data/hul_post_demerger.csv", show_col_types = FALSE)
disc <- (k$value_inr[2] - k$value_inr[1]) / k$value_inr[1] * 100

p <- ggplot(k, aes(value_inr, measure, fill = measure)) +
  geom_col(width = 0.58) +
  geom_text(aes(label = inr(value_inr)), hjust = -0.15, family = FONTH, fontface = "bold", size = 4.2) +
  annotate("rect", xmin = 52, xmax = 79, ymin = 0.55, ymax = 2.45, fill = "white") +
  annotate("text", x = 65.5, y = 1.75, label = sprintf("%.1f%%", disc), family = FONTH, fontface = "bold", size = 10, colour = pal$crimson) +
  annotate("text", x = 65.5, y = 1.05, label = "below the reference\nprice on day one", family = FONT, size = 3.2, colour = pal$ink, lineheight = 0.95) +
  scale_fill_manual(values = c(pal$mustard, pal$grey), guide = "none") +
  scale_x_continuous(limits = c(0, 80), breaks = seq(0, 40, 10), expand = c(0, 0)) +
  labs(title = "Ice cream lost its chill on debut",
       subtitle = "Kwality Wall's (India) Ltd on the NSE, 16 February 2026 (₹ per share)",
       x = NULL, y = NULL,
       caption = sprintf("HUL after the demerger: share %+.2f%% on record date (5 Dec 2025); sales %+.2f%% in Q1 FY27.\nSource: Capital Market (2–15 Mar 2026; 31 Aug–13 Sep 2026); Business Standard (5 Dec 2025).",
                         h$value_pct[1], h$value_pct[2])) +
  theme_mint() + theme(axis.text.y = element_text(colour = pal$ink, face = "bold"))
save_fig(p, "fig5_kwil_listing", 7.5, 2.9)
