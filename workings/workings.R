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
