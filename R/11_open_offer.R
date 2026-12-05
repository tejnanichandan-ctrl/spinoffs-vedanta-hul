# Figure 11 (Working 3): Magnum's open offer for Kwality Wall's - price ladder and result
source("R/00_setup.R")
o <- read_csv("data/open_offer.csv", show_col_types = FALSE)
o$lab <- paste0(o$measure, "\n", o$date)
o$lab <- factor(o$lab, levels = rev(o$lab))
o$fill <- c(pal$grey, pal$mustard, pal$mustard, pal$crimson, pal$brown)
sought <- 610893729; got <- 142126
p <- ggplot(o, aes(value_inr, lab)) +
  geom_col(aes(fill = fill), width = 0.62) +
  geom_text(aes(label = inr(value_inr)), hjust = -0.15, family = FONTH, fontface = "bold", size = 3.7) +
  annotate("rect", xmin = 50, xmax = 80, ymin = 0.45, ymax = 5.55, fill = "white") +
  annotate("text", x = 65, y = 5.05, label = "RESULT", family = FONTH, fontface = "bold", size = 3.2, colour = pal$coral) +
  annotate("text", x = 65, y = 4.3, label = "61.09 crore", family = FONTH, fontface = "bold", size = 6, colour = pal$ink) +
  annotate("text", x = 65, y = 3.75, label = "shares Magnum offered to buy (26%)", family = FONT, size = 2.45, colour = pal$ink) +
  annotate("text", x = 65, y = 2.85, label = "1,42,126", family = FONTH, fontface = "bold", size = 6, colour = pal$crimson) +
  annotate("text", x = 65, y = 2.3, label = sprintf("shares tendered (%.2f%% of the offer)", got / sought * 100), family = FONT, size = 2.45, colour = pal$ink) +
  annotate("text", x = 65, y = 1.35, label = "61.90% → 61.91%", family = FONTH, fontface = "bold", size = 4.6, colour = pal$ink) +
  annotate("text", x = 65, y = 0.85, label = "Magnum's stake before and after", family = FONT, size = 2.45, colour = pal$ink) +
  scale_fill_identity() +
  scale_x_continuous(limits = c(0, 80), breaks = seq(0, 40, 10), expand = c(0, 0)) +
  labs(title = "An open offer almost nobody took",
       subtitle = "Kwality Wall's (India) Ltd: the offer price was below the market price (₹ per share)",
       x = NULL, y = NULL,
       caption = "Price paid to Unilever = ₹2,997.84 crore ÷ 145.44 crore shares (group calculation from the Letter of Offer).\nSource: Capital Market (2–15 Mar 2026); The Week (17 Apr 2026); Letter of Offer (10 Apr 2026); post-offer advertisement (May 2026).") +
  theme_mint() + theme(axis.text.y = element_text(colour = pal$ink, face = "bold", size = 8))
save_fig(p, "fig11_open_offer", 7.5, 3.6)
