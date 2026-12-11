# Kwality Wall's: reference price -> listing -> market, against Magnum's open-offer price
source("R/ppt2/00_setup.R")
o <- read_csv("data/open_offer.csv", show_col_types = FALSE)
lv <- c("Reference\n(16 Feb)", "Listing day\n(16 Feb)", "Market\n(17 Apr)")
path <- tibble(step = factor(lv, levels = lv), price = o$value_inr[1:3], x = 1:3)
offer <- o$value_inr[4]
p <- ggplot(path, aes(x, price)) +
  annotate("rect", xmin = 0.6, xmax = 3.4, ymin = 0, ymax = offer, fill = pal$kwil, alpha = 0.22) +
  geom_hline(yintercept = offer, colour = pal$hul, linetype = "dashed", linewidth = 0.7) +
  annotate("text", x = 3.38, y = offer - 1.6, label = paste0("Open offer ", rs(offer), " (below market)"), hjust = 1, family = FONT, fontface = "bold", size = 4.1, colour = pal$hul) +
  geom_line(colour = pal$hul, linewidth = 1.5) +
  geom_point(size = 5.5, colour = pal$hul) + geom_point(size = 2.4, colour = "white") +
  geom_text(aes(label = rs(price)), vjust = -1.1, family = FONT, fontface = "bold", size = 4.6, colour = pal$ink) +
  annotate("label", x = 1.55, y = 41, label = "−25.9% on day one", family = FONT, fontface = "bold", size = 4.1,
           fill = pal$hul, colour = "white", label.size = 0, label.padding = unit(0.3, "lines")) +
  scale_x_continuous(breaks = 1:3, labels = lv, limits = c(0.6, 3.4), expand = c(0, 0)) +
  scale_y_continuous(limits = c(0, 48), breaks = seq(0, 40, 10), labels = function(x) paste0("₹", x), expand = c(0, 0)) +
  labs(x = NULL, y = "Price per share") +
  theme_case(15)
save_case(p, "case_kwil_price", 7.8, 4.5)
