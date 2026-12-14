# ESSAY charts, v2. Redrawn with the rules from the design references we used:
#  - hire-your-mck: every chart title states the conclusion; the subtitle gives units and dates.
#  - FT Visual Vocabulary (chart-doctor): chart type follows the relationship
#      value bridge -> waterfall, part-to-whole -> 100% stacked bar, before/after -> dumbbell,
#      ranking of prices -> bars, sequence -> timeline.
#  - Design principles (Gestalt): Vedanta is always green, HUL always blue, everything else grey
#      (similarity); labels sit on the data instead of in legends (proximity); one accent per chart.
#  - Lucide icons (ISC licence), one family at one stroke weight, for the diagrams.
# Sources are not repeated inside the images because the essay prints a source line under each figure.
# Run from the repository root: Rscript R/essay2/essay_figures.R
suppressPackageStartupMessages({ library(ggplot2); library(dplyr); library(readr); library(png); library(grid) })

FONT <- "Inter"
# Minimal palette (feedback: "use minimal colours"): one green family for Vedanta, one blue family for HUL,
# greys for everything else, ink for arrows and callouts. No other hues.
pal <- list(ved = "#2F6B1A", ved_l = "#E8F1E1", alu = "#4F8A2E", oil = "#77A85A", pow = "#9FC48A",
            iron = "#C6DDBA", hul = "#1F5FAE", hul_l = "#E4EDF8", kwil = "#8DB6E8", grey = "#B8BDC4",
            grey_l = "#F1F3F5", ink = "#1E2329", sub = "#5B616B", grid = "#E3E6EA", gold = "#1E2329", red = "#1E2329")
W <- 6.15  # printed width in the essay, inches

theme_essay <- function(base = 8.5) {
  theme_minimal(base_size = base, base_family = FONT) +
    theme(plot.background = element_rect(fill = "white", colour = NA),
          plot.title = element_text(face = "bold", size = base + 3, colour = pal$ink, margin = margin(b = 2)),
          plot.subtitle = element_text(size = base, colour = pal$sub, margin = margin(b = 8)),
          plot.title.position = "plot",
          panel.grid.minor = element_blank(), panel.grid.major.x = element_blank(),
          panel.grid.major.y = element_line(colour = pal$grid, linewidth = 0.35),
          axis.line.x = element_line(colour = pal$ink, linewidth = 0.45),
          axis.ticks = element_blank(),
          axis.text = element_text(colour = pal$ink, size = base - 0.5),
          axis.title = element_text(colour = pal$sub, size = base - 1),
          legend.position = "none", plot.margin = margin(8, 10, 6, 6))
}
theme_diagram <- function(base = 8.5) {
  theme_void(base_size = base, base_family = FONT) +
    theme(plot.background = element_rect(fill = "white", colour = NA),
          plot.title = element_text(face = "bold", size = base + 3, colour = pal$ink, margin = margin(b = 2)),
          plot.subtitle = element_text(size = base, colour = pal$sub, margin = margin(b = 6)),
          plot.title.position = "plot", plot.margin = margin(8, 8, 6, 8))
}
save_fig <- function(p, name, h) {
  dir.create("figures/essay2", showWarnings = FALSE, recursive = TRUE)
  ggsave(file.path("figures/essay2", paste0(name, ".png")), p, width = W, height = h, dpi = 300,
         device = ragg::agg_png, bg = "white")
  message("saved figures/essay2/", name, ".png")
}
ic <- function(name, col) png::readPNG(file.path("assets/icons", paste0(name, "_", col, ".png")))
icon <- function(name, col, x, y, s) annotation_raster(ic(name, col), x - s / 2, x + s / 2, y - s / 2, y + s / 2)
box <- function(x, y, w, h, fill, col = NA, lw = 0.4) annotate("rect", xmin = x, xmax = x + w, ymin = y, ymax = y + h, fill = fill, colour = col, linewidth = lw)
txt <- function(x, y, label, size = 8, face = "plain", col = pal$ink, hjust = 0.5, vjust = 0.5, lh = 0.95)
  annotate("text", x = x, y = y, label = label, size = size / .pt, fontface = face, colour = col, hjust = hjust, vjust = vjust, family = FONT, lineheight = lh)
arr <- function(x, y, xend, yend, col = pal$ink, lw = 0.5)
  annotate("segment", x = x, y = y, xend = xend, yend = yend, colour = col, linewidth = lw,
           arrow = arrow(length = unit(5, "pt"), type = "closed"))
rs <- function(x, d = 2) paste0("₹", formatC(x, format = "f", digits = d, big.mark = ","))

# ---------- Figure 1: how a demerger works ----------
p1 <- ggplot() + coord_fixed(xlim = c(0, 100), ylim = c(0, 30), expand = FALSE) + theme_diagram() +
  labs(title = "In a demerger the shareholders receive the new company's shares directly",
       subtitle = "Scheme of arrangement, Companies Act 2013 ss. 230–232 · no tax when the demerger conditions are met") +
  # before
  box(0, 0, 27, 30, pal$grey_l) + txt(13.5, 27, "BEFORE", 7, "bold", pal$sub) +
  box(4, 13, 19, 10, "white", pal$ink) + icon("building", "k", 8.5, 18, 5) + txt(16, 18, "Parent\ncompany", 7.5, "bold") +
  annotate("segment", x = 13.5, y = 13, xend = 13.5, yend = 9.6, colour = pal$ink, linewidth = 0.4) +
  icon("users", "k", 9.5, 5.5, 5) + txt(17, 5.5, "Shareholders\nhold 1 share", 7) +
  # scheme
  arr(29, 15, 41, 15, pal$sub, 0.7) +
  box(42, 0, 24, 30, pal$grey_l) + txt(54, 27, "THE SCHEME", 7, "bold", pal$sub) +
  icon("landmark", "k", 54, 19.5, 6) +
  txt(54, 9, "Business moves at book value\nNCLT sanctions the scheme\nNo cash is paid", 7, lh = 1.15) +
  arr(67, 15, 72, 15, pal$sub, 0.7) +
  # after
  box(73, 0, 27, 30, pal$grey_l) + txt(86.5, 27, "AFTER", 7, "bold", pal$sub) +
  box(74.5, 14.5, 11.5, 9, "white", pal$ved, 0.6) + txt(80.2, 19, "Parent", 7, "bold", pal$ved) +
  box(87.5, 14.5, 11.5, 9, "white", pal$hul, 0.6) + txt(93.2, 19, "Resulting\ncompany", 7, "bold", pal$hul) +
  annotate("segment", x = 80.2, y = 14.5, xend = 86.5, yend = 10, colour = pal$ink, linewidth = 0.4) +
  annotate("segment", x = 93.2, y = 14.5, xend = 86.5, yend = 10, colour = pal$ink, linewidth = 0.4) +
  icon("users", "k", 81, 5.5, 5) + txt(90.5, 5.5, "Same holders,\n1 share of each", 7)
save_fig(p1, "e1_demerger_flow", 2.35)

# ---------- Figure 2: group structure ----------
node <- function(x, y, w, h, name, note, col, fill = "white")
  list(box(x, y, w, h, fill, pal$grid), annotate("rect", xmin = x, xmax = x + w, ymin = y + h - 1.1, ymax = y + h, fill = col),
       txt(x + w / 2, y + h / 2 + 0.6, name, 7.2, "bold"), txt(x + w / 2, y + h / 2 - 2.6, note, 6.5, col = pal$sub))
kids <- data.frame(x = c(1.5, 26, 50.5, 75), name = c("Vedanta Aluminium\nMetal", "Vedanta Oil\nand Gas", "Vedanta Power", "Vedanta Iron\nand Steel"),
                   note = c("aluminium", "oil and gas", "thermal power", "iron ore, steel"), col = rep(pal$ved, 4))
p2 <- ggplot() + coord_fixed(xlim = c(0, 100), ylim = c(0, 50), expand = FALSE) + theme_diagram() +
  labs(title = "Vedanta became five listed companies and HUL became two",
       subtitle = "Each holder received 1 new share of every resulting company per share held") +
  box(0, 17, 100, 33, pal$ved_l) + txt(1.5, 48, "VEDANTA · 1 INTO 5", 7, "bold", pal$ved, hjust = 0) +
  node(36, 37, 28, 9.5, "Vedanta Limited", "continues as parent · zinc, silver", pal$ved) +
  annotate("segment", x = 50, y = 37, xend = 50, yend = 33.5, colour = pal$ink, linewidth = 0.4) +
  annotate("segment", x = 13.25, y = 33.5, xend = 86.75, yend = 33.5, colour = pal$ink, linewidth = 0.4) +
  lapply(kids$x + 11.75, function(cx) arr(cx, 33.5, cx, 30.7, pal$ink, 0.4)) +
  lapply(seq_len(4), function(i) node(kids$x[i], 19, 23.5, 11.5, kids$name[i], kids$note[i], kids$col[i])) +
  box(0, 0, 100, 15, pal$hul_l) + txt(1.5, 13, "HUL · 1 INTO 2", 7, "bold", pal$hul, hjust = 0) +
  node(18, 1.5, 28, 9.5, "Hindustan Unilever", "keeps all other FMCG", pal$hul) +
  arr(47, 6.2, 53, 6.2, pal$ink, 0.45) + txt(50, 8.2, "1:1", 6.5, "bold", pal$sub) +
  node(54, 1.5, 28, 9.5, "Kwality Wall's (India)", "ice cream", pal$kwil)
save_fig(p2, "e2_group_structure", 3.25)

# ---------- Figures 3a and 3b: timelines ----------
tl <- read_csv("data/timeline.csv", show_col_types = FALSE)
timeline <- function(d, col, title, sub, gaps) {
  n <- nrow(d); d$x <- seq(10, 90, length.out = n); d$up <- seq_len(n) %% 2 == 1
  g <- data.frame(x = head(d$x, -1) + diff(d$x) / 2, lab = gaps)
  ggplot(d) + coord_cartesian(xlim = c(0, 100), ylim = c(-12, 12), expand = FALSE) + theme_diagram() +
    labs(title = title, subtitle = sub) +
    annotate("segment", x = 2, xend = 98, y = 0, yend = 0, colour = pal$grey, linewidth = 1.2) +
    geom_segment(aes(x = x, xend = x, y = 0, yend = ifelse(up, 4.2, -4.2)), colour = pal$grey, linewidth = 0.4) +
    geom_point(aes(x = x, y = 0), size = 3.2, colour = "white", fill = col, shape = 21, stroke = 1.2) +
    geom_text(aes(x = x, y = ifelse(up, 9.2, -6.2), label = date_label), family = FONT, fontface = "bold", size = 7.2 / .pt, colour = col) +
    geom_text(aes(x = x, y = ifelse(up, 6.2, -9.4), label = event), family = FONT, size = 6.8 / .pt, colour = pal$ink, lineheight = 0.9) +
    geom_label(data = g, aes(x = x, y = 0, label = lab), family = FONT, size = 6 / .pt, colour = pal$sub, fill = "white",
               label.size = 0, label.padding = unit(1.2, "pt"))
}
tv <- tl %>% filter(company == "Vedanta")
p3a <- timeline(tv, pal$ved, "Vedanta's split took 32 months from board approval to listing",
                "Key dates, 2023–2026 · spacing shows order, gaps are labelled",
                c("31 months", "10 days", "1 day", "6 weeks"))
save_fig(p3a, "e3a_timeline_vedanta", 2.0)
th <- tl %>% filter(company == "HUL") %>% mutate(event = gsub("Magnum buys Unilever's 61.9%", "Magnum buys\nUnilever's 61.9%", event),
                                                 event = gsub("Open offer at ", "Open offer\nat ", event))
p3b <- timeline(th, pal$hul, "HUL's ice-cream exit took 25 months from decision to open offer",
                "Key dates, 2024–2026 · spacing shows order, gaps are labelled",
                c("8 months", "11 months", "1 month", "4 days", "10 weeks", "1 month", "1 month"))
save_fig(p3b, "e3b_timeline_hul", 2.0)

# ---------- At a glance: a plain comparison table (thin rules, no boxes) ----------
gl <- data.frame(
  metric = c("Listed companies after the split", "Market result", "Original cost kept by the parent", "New shares listed"),
  ved = c("1 → 5", "+18.5%", "52.34%", "15 Jun 2026"),
  vedn = c("parent plus four new companies", "value of one original share", "rest split across four new companies", "Vedanta's four companies"),
  hul = c("1 → 2", "−25.9%", "98.09%", "16 Feb 2026"),
  huln = c("HUL plus Kwality Wall's", "Kwality Wall's debut vs reference", "1.91% went to Kwality Wall's", "Kwality Wall's"))
ny <- nrow(gl); yy <- rev(seq_len(ny)) * 10
pg <- ggplot() + coord_cartesian(xlim = c(0, 100), ylim = c(4, ny * 10 + 9), expand = FALSE) + theme_diagram() +
  labs(title = "Same 1:1 route, opposite market results", subtitle = "The two spin-offs in four measures") +
  txt(40, ny * 10 + 6.5, "Vedanta", 8.5, "bold", pal$ved, hjust = 0) + txt(71, ny * 10 + 6.5, "HUL", 8.5, "bold", pal$hul, hjust = 0) +
  annotate("segment", x = 0, xend = 100, y = ny * 10 + 4, yend = ny * 10 + 4, colour = pal$ink, linewidth = 0.5) +
  annotate("segment", x = 0, xend = 100, y = yy - 5, yend = yy - 5, colour = pal$grid, linewidth = 0.35) +
  annotate("text", x = 0, y = yy, label = gl$metric, hjust = 0, family = FONT, size = 7.6 / .pt, colour = pal$ink) +
  annotate("text", x = 40, y = yy + 1.6, label = gl$ved, hjust = 0, family = FONT, fontface = "bold", size = 9 / .pt, colour = pal$ink) +
  annotate("text", x = 40, y = yy - 2.3, label = gl$vedn, hjust = 0, family = FONT, size = 6.6 / .pt, colour = pal$sub) +
  annotate("text", x = 71, y = yy + 1.6, label = gl$hul, hjust = 0, family = FONT, fontface = "bold", size = 9 / .pt, colour = pal$ink) +
  annotate("text", x = 71, y = yy - 2.3, label = gl$huln, hjust = 0, family = FONT, size = 6.6 / .pt, colour = pal$sub)
save_fig(pg, "e9_at_a_glance", 2.05)

# ---------- Figure 4: value bridge (waterfall) ----------
v <- read_csv("data/vedanta_value_per_share.csv", show_col_types = FALSE)
before <- v$value_inr[v$stage == "Before"]
parts <- v %>% filter(stage == "After") %>% arrange(desc(value_inr))
wf <- data.frame(lab = c("Before\n(17 Apr)", parts$component, "After\n(15 Jun)"),
                 start = c(0, cumsum(c(0, head(parts$value_inr, -1))), 0),
                 end = c(before, cumsum(parts$value_inr), sum(parts$value_inr)))
wf$lab <- factor(wf$lab, levels = wf$lab); wf$fill <- c(pal$grey, pal$ved, rep(pal$ved, nrow(parts) - 1), pal$ved)
wf$fill[2:(nrow(wf) - 1)] <- unname(c("Vedanta Ltd" = pal$ved, "Aluminium" = pal$alu, "Oil & Gas" = pal$oil, "Power" = pal$pow, "Iron & Steel" = pal$iron)[as.character(parts$component)])
wf$val <- wf$end - wf$start; wf$i <- seq_len(nrow(wf))
p4 <- ggplot(wf) + theme_essay() +
  labs(title = "One ₹787.50 Vedanta share became ₹933 across five companies (+18.5%)",
       subtitle = "Value of one original share, ₹ · parts at their 15 June 2026 listing prices", x = NULL, y = NULL) +
  geom_rect(aes(xmin = i - 0.38, xmax = i + 0.38, ymin = start, ymax = end, fill = fill)) +
  geom_segment(data = wf[2:(nrow(wf) - 1), ], aes(x = i + 0.38, xend = i + 0.62, y = end, yend = end), colour = pal$sub, linewidth = 0.3, linetype = "dotted") +
  geom_text(aes(x = i, y = pmax(start, end) + 22, label = mapply(function(a) rs(a, ifelse(a %% 1 == 0, 0, 2)), val)), family = FONT, fontface = "bold", size = 7.5 / .pt, colour = pal$ink) +
  annotate("segment", x = 1, xend = 1, y = 850, yend = 1040, colour = pal$gold, linewidth = 0.4) +
  annotate("segment", x = 1, xend = nrow(wf), y = 1040, yend = 1040, colour = pal$gold, linewidth = 0.4) +
  annotate("segment", x = nrow(wf), xend = nrow(wf), y = 1040, yend = 980, colour = pal$gold, linewidth = 0.4) +
  annotate("label", x = (1 + nrow(wf)) / 2, y = 1040, label = "+₹145.50 (+18.5%)", family = FONT, fontface = "bold",
           size = 7.5 / .pt, colour = pal$gold, fill = "white", label.size = 0) +
  scale_fill_identity() + scale_x_continuous(breaks = wf$i, labels = levels(wf$lab)) +
  scale_y_continuous(labels = function(x) paste0("₹", x), limits = c(0, 1085), breaks = seq(0, 1000, 250), expand = c(0, 0))
save_fig(p4, "e4_vedanta_value", 2.75)

# ---------- Figure 5: Kwality Wall's prices ----------
o <- read_csv("data/open_offer.csv", show_col_types = FALSE) %>% slice(1:4) %>%
  mutate(lab = c("Reference\nprice", "Listing\nprice", "Market\nprice", "Open-offer\nprice"),
         when = c("16 Feb 2026", "16 Feb 2026", "17 Apr 2026", "23 Apr–7 May"),
         i = row_number(), fill = c(pal$grey, pal$hul, pal$kwil, pal$kwil))
p5 <- ggplot(o) + theme_essay() +
  labs(title = "Kwality Wall's listed 26% below reference, and the offer came in lower",
       subtitle = "Price per share, ₹", x = NULL, y = NULL) +
  geom_col(aes(x = i, y = value_inr, fill = fill), width = 0.6) +
  geom_text(aes(x = i, y = value_inr + 1.6, label = rs(value_inr)), family = FONT, fontface = "bold", size = 8 / .pt) +
  geom_text(aes(x = i, y = -4.2, label = when), family = FONT, size = 6.5 / .pt, colour = pal$sub) +
  annotate("curve", x = 1.3, xend = 1.75, y = 42.5, yend = 32.5, curvature = -0.3, colour = pal$hul, linewidth = 0.45,
           arrow = arrow(length = unit(4, "pt"), type = "closed")) +
  annotate("text", x = 1.62, y = 43, label = "−25.9% on debut", family = FONT, fontface = "bold", size = 7.5 / .pt, colour = pal$hul, hjust = 0) +
  annotate("text", x = 4.36, y = 30.5, label = "Only 0.02% of shares\nwere tendered", family = FONT, size = 7 / .pt, colour = pal$sub, hjust = 1, lineheight = 0.95) +
  scale_fill_identity() + scale_x_continuous(breaks = o$i, labels = o$lab) +
  scale_y_continuous(labels = function(x) paste0("₹", x), limits = c(-6.5, 47), breaks = seq(0, 40, 10), expand = c(0, 0)) +
  coord_cartesian(clip = "off")
save_fig(p5, "e5_kwil_listing", 2.75)

# ---------- Figure 6: cost apportionment (100% stacked bars) ----------
cst <- read_csv("data/cost_apportionment.csv", show_col_types = FALSE) %>%
  mutate(company = recode(company, "Kwality Wall's" = "KWIL", "Kwality Walls" = "KWIL", "Hindustan Unilever" = "HUL"))
ord <- c("Vedanta Ltd", "Oil & Gas", "Power", "Aluminium", "Iron & Steel", "HUL", "KWIL")
cols <- c("Vedanta Ltd" = pal$ved, "Oil & Gas" = pal$oil, "Power" = pal$pow, "Aluminium" = pal$alu, "Iron & Steel" = pal$iron, "HUL" = pal$hul, "KWIL" = pal$kwil)
cst <- cst %>% mutate(company = factor(company, levels = rev(ord)), y = ifelse(group == "Vedanta", 2, 1)) %>%
  arrange(y, desc(company)) %>% group_by(y) %>% mutate(xend = cumsum(cost_share_pct), xstart = xend - cost_share_pct) %>% ungroup()
p6 <- ggplot(cst) + theme_essay() + theme(panel.grid.major.y = element_blank(), panel.grid.major.x = element_line(colour = pal$grid, linewidth = 0.35),
                                          axis.line.x = element_blank(), axis.text.y = element_text(face = "bold", size = 8.5)) +
  labs(title = "Each parent kept most of the shareholders' original cost",
       subtitle = "Share of the original cost of acquisition given to each company, % (split by net worth)", x = NULL, y = NULL) +
  geom_rect(aes(xmin = xstart, xmax = xend, ymin = y - 0.32, ymax = y + 0.32, fill = company), colour = "white", linewidth = 0.6) +
  geom_text(data = filter(cst, cost_share_pct < 10, group == "Vedanta"), aes(x = ifelse(company == "Aluminium", xend - 0.3, xstart + 0.3), hjust = ifelse(company == "Aluminium", 1, 0), y = y + 0.52,
            label = paste0(company, "\n", sprintf("%.2f", cost_share_pct), "%")), colour = pal$ved, family = FONT, fontface = "bold", size = 6.5 / .pt, lineheight = 0.9) +
  geom_text(data = filter(cst, cost_share_pct >= 10), aes(x = (xstart + xend) / 2, y = y + 0.07,
            label = paste0(sprintf("%.2f", cost_share_pct), "%"), colour = I(ifelse(company %in% c("Power", "Iron & Steel", "KWIL"), pal$ink, "white"))), family = FONT, fontface = "bold", size = 7.2 / .pt) +
  geom_text(data = filter(cst, cost_share_pct >= 10), aes(x = (xstart + xend) / 2, y = y - 0.15, label = company, colour = I(ifelse(company %in% c("Power", "Iron & Steel", "KWIL"), pal$ink, "white"))),
            family = FONT, size = 6.3 / .pt) +
  annotate("text", x = 100.8, y = 1, label = "KWIL 1.91%", family = FONT, fontface = "bold", size = 7 / .pt, colour = pal$hul, hjust = 0) +
  scale_fill_manual(values = cols) +
  scale_y_continuous(breaks = c(2, 1), labels = c("Vedanta", "HUL"), limits = c(0.6, 2.75)) +
  scale_x_continuous(labels = function(x) paste0(x, "%"), breaks = seq(0, 100, 25), expand = c(0, 0)) +
  coord_cartesian(xlim = c(0, 100), clip = "off") + theme(plot.margin = margin(8, 52, 6, 6))
save_fig(p6, "e6_cost_apportionment", 2.2)

# ---------- Figure 7: book vs market (dumbbell) ----------
bm <- data.frame(company = c("Aluminium", "Vedanta Ltd", "Oil & Gas", "Power", "Iron & Steel"),
                 book = c(7.15, 52.34, 21.49, 12.23, 6.79), market = c(55.9, 33.4, 4.1, 4.5, 2.1))
bm$company <- factor(bm$company, levels = rev(bm$company)); bm$col <- ifelse(bm$market > bm$book, pal$alu, pal$sub)
p7 <- ggplot(bm, aes(y = company)) + theme_essay() +
  theme(panel.grid.major.y = element_blank(), panel.grid.major.x = element_line(colour = pal$grid, linewidth = 0.35), axis.line.x = element_blank(),
        axis.text.y = element_text(face = "bold")) +
  labs(title = "Aluminium carries 7% of the book cost but 56% of the market value",
       subtitle = "Share of the five companies, % · dot = book value (cost split) · arrow = market value at listing", x = NULL, y = NULL) +
  geom_segment(aes(x = book, xend = market, yend = company, colour = col), linewidth = 1,
               arrow = arrow(length = unit(5, "pt"), type = "closed")) +
  geom_point(aes(x = book), size = 2.6, colour = pal$grey) +
  geom_text(aes(x = book, label = paste0(round(book, 1), "%")), nudge_y = 0.33, family = FONT, size = 6.6 / .pt, colour = pal$sub) +
  geom_text(aes(x = market, label = paste0(market, "%"), colour = col), nudge_y = -0.33, family = FONT, fontface = "bold", size = 7 / .pt) +
  scale_colour_identity() + scale_x_continuous(labels = function(x) paste0(x, "%"), limits = c(0, 62), breaks = seq(0, 60, 20), expand = c(0, 0))
save_fig(p7, "e7_book_vs_market", 2.55)

# ---------- Figure 8: three lessons as numbered rows (no boxes or icons) ----------
L <- data.frame(n = c("1", "2", "3"),
  head = c("No value is created on the day", "The market prices each part on its own", "The books use book value, not market value"),
  num = c("₹787.50 → ₹933", "+18.5% vs −25.9%", "7.15% vs 55.9%"),
  body = c("The parent's price fall on the ex-date equals the value handed to holders as new shares.",
           "Vedanta's parts were worth more apart; Kwality Wall's listed below its reference price.",
           "Aluminium's share of Vedanta's cost compared with its share of market value at listing."))
yy <- c(30, 19, 8)
p8 <- ggplot() + coord_cartesian(xlim = c(0, 100), ylim = c(2, 36.5), expand = FALSE) + theme_diagram() +
  labs(title = "Three lessons from the two demergers", subtitle = "Each lesson with the number that shows it") +
  annotate("segment", x = 0, xend = 100, y = 36, yend = 36, colour = pal$ink, linewidth = 0.5) +
  annotate("segment", x = 0, xend = 100, y = c(24.5, 13.5), yend = c(24.5, 13.5), colour = pal$grid, linewidth = 0.35) +
  annotate("text", x = 1, y = yy + 1.5, label = L$n, hjust = 0, family = FONT, fontface = "bold", size = 16 / .pt, colour = pal$grey) +
  annotate("text", x = 7, y = yy + 2.6, label = L$head, hjust = 0, family = FONT, fontface = "bold", size = 8.6 / .pt, colour = pal$ink) +
  annotate("text", x = 7, y = yy - 1.6, label = L$body, hjust = 0, family = FONT, size = 7.2 / .pt, colour = pal$sub) +
  annotate("text", x = 100, y = yy + 2.6, label = L$num, hjust = 1, family = FONT, fontface = "bold", size = 9 / .pt, colour = pal$ink)
save_fig(p8, "e8_takeaways", 2.3)
