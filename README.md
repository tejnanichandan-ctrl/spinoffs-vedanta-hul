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

## Presentation charts (`figures/ppt/`)

A second set of charts, drawn from the same CSV files for the slides rather than the essay: bigger type, labels on the data instead of legends, no titles inside the chart (the slide carries the heading), and brand colours so the two companies read apart at a glance. Vedanta uses Yale blue and leaf green with three companion colours for its new companies; HUL uses Unilever blue. Code is in `R/ppt/`, with shared settings in `R/ppt/00_ppt_setup.R` (fonts: Montserrat and Inter).

| File | Slide | What it shows |
|---|---|---|
| `figures/ppt/ppt_value.png` | Outcomes | One Vedanta share: ₹787.50 before, ₹271.55 on the ex-date, ₹933 once all five listed |
| `figures/ppt/ppt_kwil_path.png` | Outcomes | Kwality Wall's price path, reference ₹40.20 to the ₹21.33 open offer |
| `figures/ppt/ppt_debt.png` | Rationale | Vedanta Resources' gross debt, US$9.7 bn to US$4.8 bn |
| `figures/ppt/ppt_cost_donuts.png` | Accounting | Cost split on net worth, as two donuts (Vedanta, HUL) |
| `figures/ppt/ppt_slope.png` | Accounting | Each company's share of book value vs share of market value |
| `figures/ppt/ppt_book_market_bars.png` | Accounting (slide 6) | Same comparison as grouped bars with axes and gridlines |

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


## Final deck charts (R/ppt2 → figures/ppt2)

Case-competition style: axis lines, light gridlines, units on axes, direct labels and one callout per chart.
Vedanta companies use greens plus three companion colours; HUL uses blues (palette checked for colour-blind separation).

| File | Slide | Shows |
|---|---|---|
| `case_value_waterfall.png` | Listing | ₹787.50 → ₹933 value bridge across the five Vedanta companies |
| `case_kwil_price.png` | Listing | Kwality Wall's reference, listing and market price vs the ₹21.33 open offer |
| `case_vrl_debt.png` | Purpose | Vedanta Resources gross debt, Mar 2022 – Jun 2025 |
| `case_cost_split.png` | Investor cost | Share of a holder's original cost per company (Vedanta and HUL) |
| `case_book_market.png` | Investor cost | Book-value share vs market-value share, by Vedanta company |
