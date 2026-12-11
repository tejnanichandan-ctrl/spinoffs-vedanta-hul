# Value bridge: one Vedanta share before the split vs the five shares after listing (15 Jun 2026)
source("R/ppt2/00_setup.R")
v <- read_csv("data/vedanta_value_per_share.csv", show_col_types = FALSE)
before <- v$value_inr[v$stage == "Before"]
parts <- v |> filter(stage == "After") |> select(component, value_inr)
parts <- parts[match(c("Vedanta Ltd", "Aluminium", "Power", "Oil & Gas", "Iron & Steel"), parts$component), ]
total <- sum(parts$value_inr)
d <- tibble(step = c("Before\n17 Apr", parts$component, "After\n15 Jun"),
            start = c(0, c(0, cumsum(parts$value_inr))[1:5], 0),
            end = c(before, cumsum(parts$value_inr), total),
            fill = c("before", parts$component, "after")) |>
  mutate(step = factor(step, levels = step), id = row_number(),
         lab = c(rs(before), paste0("+", formatC(parts$value_inr, format = "f", digits = 2)), rs(total)))
fills <- c(before = pal$grey, after = pal$ink, ved_cols)
p <- ggplot(d) +
  geom_hline(yintercept = before, colour = pal$sub, linetype = "dashed", linewidth = 0.5) +
  geom_rect(aes(xmin = id - 0.36, xmax = id + 0.36, ymin = start, ymax = end, fill = fill), colour = "white", linewidth = 0.4) +
  geom_segment(data = d[2:6, ], aes(x = id + 0.36, xend = id + 0.64, y = end, yend = end), colour = pal$sub, linewidth = 0.4) +
  geom_text(aes(x = id, y = end, label = lab), vjust = -0.55, family = FONT, fontface = "bold", size = 4.4, colour = pal$ink) +
  annotate("label", x = 6.15, y = 1065, label = "+₹145.50 per share (+18.5%)", family = FONT, fontface = "bold", size = 4.4,
           fill = pal$ved, colour = "white", label.size = 0, label.padding = unit(0.35, "lines")) +
  scale_fill_manual(values = fills) +
  scale_x_continuous(breaks = d$id, labels = levels(d$step), expand = expansion(add = 0.5)) +
  scale_y_continuous(limits = c(0, 1120), breaks = seq(0, 1000, 200), labels = function(x) paste0("₹", x), expand = c(0, 0)) +
  labs(x = NULL, y = "Value of holdings from 1 original share") +
  theme_case(15)
save_case(p, "case_value_waterfall", 9.0, 4.7)
