# PPT chart: Kwality Wall's price journey, from reference price to Magnum's open offer (₹ per share)
source("R/ppt/00_ppt_setup.R")
o <- read_csv("data/open_offer.csv", show_col_types = FALSE)
path <- tibble(step = factor(c("Reference\n16 Feb", "Listing\n16 Feb", "Market\n17 Apr"), levels = c("Reference\n16 Feb", "Listing\n16 Feb", "Market\n17 Apr")),
               price = o$value_inr[1:3])
offer <- o$value_inr[4]
p <- ggplot(path, aes(step, price, group = 1)) +
  annotate("rect", xmin = 0.6, xmax = 3.4, ymin = 15, ymax = offer, fill = ppt$kwil, alpha = 0.18) +
  annotate("segment", x = 0.6, xend = 3.35, y = offer, yend = offer, colour = ppt$hul, linetype = "dashed", linewidth = 0.8) +
  annotate("text", x = 3.42, y = offer + 0.8, label = paste0("Open offer ", rs(offer)), hjust = 0, family = HEAD, fontface = "bold", size = 4.6, colour = ppt$hul) +
  geom_line(colour = ppt$hul, linewidth = 1.6) +
  geom_point(size = 7, colour = ppt$hul) + geom_point(size = 3, colour = "white") +
  geom_text(aes(label = rs(price)), vjust = -1.3, family = HEAD, fontface = "bold", size = 6, colour = ppt$ink) +
  annotate("label", x = 1.5, y = 37.5, label = "−25.9% on day one", family = HEAD, fontface = "bold", size = 4.8,
           fill = ppt$hul, colour = "white", label.size = 0, label.padding = unit(0.35, "lines")) +
  annotate("text", x = 3.42, y = 17.6, label = "Offer below market:\nonly 0.02% tendered", hjust = 0, family = BODY, size = 3.9, colour = ppt$sub, lineheight = 0.95) +
  scale_y_continuous(limits = c(15, 46), expand = c(0, 0)) +
  scale_x_discrete(expand = expansion(add = c(0.4, 1.35))) +
  coord_cartesian(clip = "off") +
  theme_ppt() + theme(axis.text.y = element_blank(), axis.text.x = element_text(family = HEAD, face = "bold", colour = ppt$ink, size = 13))
save_ppt(p, "ppt_kwil_path", 8.3, 4.1)
