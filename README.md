# Spin-offs as a Tool of Corporate Restructuring: Vedanta and HUL

R code, data and figures for the Major 8 (Accounting for Corporate Restructuring) group essay at Symbiosis College of Arts and Commerce, Pune. The essay compares two Indian demergers:

- **Vedanta Ltd** (2026): four businesses (Aluminium, Oil & Gas, Power, Iron & Steel) spun off 1:1, listed on 15 June 2026.
- **Hindustan Unilever Ltd** (2025): ice-cream business demerged 1:1 into Kwality Wall's (India) Ltd (KWIL), listed on 16 February 2026.

Subject teacher: Dr. Tessy Thadathil · Division D · Academic Year 2026–2027

## Figures

| File | Essay section | What it shows |
|---|---|---|
| `figures/fig1_demerger_flow.png` | 1. Introduction | How a demerger works |
| `figures/fig2_group_structure.png` | 2. Reasons | Group structure after each demerger |
| `figures/fig3a_timeline_vedanta.png` | 2.1 Reasons | Vedanta's timeline |
| `figures/fig3b_timeline_hul.png` | 2.2 Reasons | HUL's timeline, up to Magnum's open offer |
| `figures/fig4_vedanta_value.png` | 3.1 Outcomes | Value of one Vedanta share before (₹787.50) and after (₹933) |
| `figures/fig5_kwil_listing.png` | 3.2 Outcomes | KWIL listing vs reference price; HUL after the demerger |
| `figures/fig6_cost_apportionment.png` | 4. Comparison | Apportionment of the cost of acquisition |
| `figures/fig7_book_vs_market.png` | 4. Comparison | Book value (cost share) vs listing price |
| `figures/fig8_takeaways.png` | 5. Conclusion | Three lessons, each with a small chart |
| `figures/fig9_numbers_strip.png` | 3. Outcomes | "Spin-offs in numbers" headline strip |
| `figures/fig10_vrl_debt.png` | Working 2 | Gross debt of Vedanta Resources Ltd |
| `figures/fig11_open_offer.png` | Working 3 | Magnum's open offer for Kwality Wall's: prices and result |
| `figures/fig12_networth_waffle.png` | Working 1 | How every ₹100 of a Vedanta shareholder's cost was split |

## Repository layout

```
data/          input data (CSV), one source column per row
R/00_setup.R   packages, colour palette, theme, save helper
R/01-12_*.R    one script per figure (Mint-style theme in 00_setup.R)
workings/      workings.R (Workings 1-3 in the essay) and its output
docs/          section_workings/: one working file per essay section, plus the full sources list
figures/       generated PNGs (250 dpi)
run_all.R      rebuilds every figure and the workings
```

## How to run

Requires R 4.3+ with `ggplot2`, `dplyr`, `readr`, `tidyr`, `forcats` and `ragg`, and the Inter font (a free font close to Sanomat Sans, the typeface used in Mint's charts).

```r
install.packages(c("ggplot2", "dplyr", "readr", "ragg"))
```

From the repository root:

```bash
Rscript run_all.R
```

On Linux, run with a UTF-8 locale (`LC_ALL=C.UTF-8 Rscript run_all.R`) so the rupee sign renders. `session_info.txt` records the versions used.

## Workings

`workings/workings.R` reproduces the calculations in the essay:

1. Value per original Vedanta share: 311.20 + 522.00 + 41.80 + 38.00 + 20.00 = ₹933.00, which is +18.5% on ₹787.50.
2. KWIL listing discount: (29.80 − 40.20) ÷ 40.20 = −25.9%.
3. Cost apportionment for 100 shares, using assumed purchase prices of ₹500 (Vedanta) and ₹2,400 (HUL).

## Data sources

Each CSV row names its source. Main sources: *Capital Market* (fortnightly issues, March to November 2026), Business Today, Business Standard, Moneylife, NewsBytes, Outlook Business, Upstox, FoodNavigator, Angel One, FilingReader (BSE filings), Mint (Mumbai), The Week, the Kwality Wall's Letter of Offer and NSE notices. Prices are as reported and were not independently verified; the ₹787.50 and ₹933 figures come from different dates, so part of the change reflects general market movement.

## Authors

5804 Nikhilranjan Manishkumar Jha · 5821 Piyush Vilas Gharte · 5822 Chandan Pavan Tejnani · 5852 Parth Rathod · 6033 Nikhil Sahoo

## Licence

Code: MIT (see `LICENSE`).
