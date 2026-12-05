# Workings 1-3 used in the essay. Run from the repo root: Rscript workings/workings.R
suppressPackageStartupMessages({ library(readr); library(dplyr) })

v <- read_csv("data/vedanta_value_per_share.csv", show_col_types = FALSE)
k <- read_csv("data/kwil_listing.csv", show_col_types = FALSE)
ca <- read_csv("data/cost_apportionment.csv", show_col_types = FALSE)

cat("Working 1: value per original Vedanta share\n")
after <- sum(v$value_inr[v$stage == "After"]); before <- v$value_inr[v$stage == "Before"]
cat(sprintf("  After (15 Jun 2026) = %s = Rs %.2f\n", paste(sprintf("%.2f", v$value_inr[v$stage == "After"]), collapse = " + "), after))
cat(sprintf("  Before (17 Apr 2026) = Rs %.2f\n  Change = %.1f%%\n\n", before, (after - before) / before * 100))

cat("Working 2: KWIL listing discount\n")
ref <- k$value_inr[1]; lst <- k$value_inr[2]
cat(sprintf("  (%.2f - %.2f) / %.2f x 100 = %.1f%%\n", lst, ref, ref, (lst - ref) / ref * 100))
cat(sprintf("  vs Nuvama estimate Rs 50-55: %.0f%% to %.0f%% lower\n\n", (1 - lst / 50) * 100, (1 - lst / 55) * 100))

cat("Working 3: cost apportionment for 100 shares (illustrative purchase prices)\n")
buy <- c(Vedanta = 500, HUL = 2400)
w3 <- ca |> mutate(cost_100 = round(cost_share_pct / 100 * buy[group] * 100),
                   cost_per_share = round(cost_share_pct / 100 * buy[group], 2))
print(as.data.frame(w3[, c("group", "company", "cost_share_pct", "cost_100", "cost_per_share")]), row.names = FALSE)
cat("\n  Totals check:\n"); print(w3 |> group_by(group) |> summarise(pct = sum(cost_share_pct), cost = sum(cost_100)))

cat("\nWorking 5: Vedanta Resources debt (US$ bn)\n")
d <- read_csv("data/vrl_debt.csv", show_col_types = FALSE)
print(as.data.frame(d[, c("label", "gross_debt_usd_bn")]), row.names = FALSE)
cat(sprintf("  Fall Mar 2022 to Jun 2025 = %.1f bn (%.1f%%)\n", d$gross_debt_usd_bn[1] - tail(d$gross_debt_usd_bn, 1),
            (d$gross_debt_usd_bn[1] - tail(d$gross_debt_usd_bn, 1)) / d$gross_debt_usd_bn[1] * 100))

cat("\nWorking 6: Magnum's open offer for Kwality Wall's\n")
total <- 2349591262; sold <- 1454412858; sought <- 610893729; got <- 142126; price <- 21.33
cat(sprintf("  26%% of total shares = %.1f -> offer for %s shares\n", total * 0.26, format(sought, big.mark = ",")))
cat(sprintf("  Maximum cost = %.2f crore\n", sought * price / 1e7))
cat(sprintf("  Price paid to Unilever per share = %.2f\n", 29978379437.58 / sold))
cat(sprintf("  Offer vs market (25.22) = %.1f%%\n", (price - 25.22) / 25.22 * 100))
cat(sprintf("  Tendered = %.3f%% of offer; amount paid = Rs %.2f\n", got / sought * 100, got * price))
cat(sprintf("  Holding before %.2f%%, after %.2f%%\n", sold / total * 100, (sold + got) / total * 100))
