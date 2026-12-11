# Spin-offs as a Tool of Corporate Restructuring: Vedanta and HUL

![R](https://img.shields.io/badge/R-4.3%2B-276DC3?logo=r&logoColor=white) ![ggplot2](https://img.shields.io/badge/charts-ggplot2-1f5fae) ![License: MIT](https://img.shields.io/badge/license-MIT-green)

Group assignment for **Major 8: Accounting for Corporate Restructuring**, B.Com, Symbiosis College of Arts and Commerce, Pune (Division D, 2026–27). Subject teacher: Dr. Tessy Thadathil.

We compare two Indian demergers that used the same legal route and got opposite results. Vedanta Ltd split into five listed companies in 2026, and one original share ended up worth 18.5% more. Hindustan Unilever spun its ice-cream business off into Kwality Wall's (India) Ltd, which listed 25.9% below its reference price. This repository holds the essay, the slide deck, every working, and the R code and data behind each chart.

![Cover slide](assets/slides/01_cover.jpg)

## The question

Both companies used an NCLT-sanctioned scheme under ss. 230–232 of the Companies Act, 2013, with a 1:1 share entitlement that kept the demerger tax-neutral. So why did Vedanta's split add value for shareholders while HUL's did not?

## What we found

| | Vedanta Ltd | Hindustan Unilever Ltd |
|---|---|---|
| What was spun off | Aluminium, Oil & Gas, Power, Iron & Steel | Ice cream (about 3% of turnover) |
| Who decided | Vedanta's own board (29 Sep 2023) | Parent Unilever, exiting ice cream worldwide (Mar 2024) |
| Listing date | 15 June 2026 | 16 February 2026 |
| Market result | ₹787.50 became ₹933 per original share (+18.5%) | KWIL opened at ₹29.80 against ₹40.20 (−25.9%) |
| Cost kept by the parent | 52.34% | 98.09% |
| Tax law | Income-tax Act, 2025, s. 2(35) | Income-tax Act, 1961, s. 2(19AA) |
| What came next | Real-estate demerger planned (1 for 20) | Magnum's open offer at ₹21.33; only 0.02% tendered |

The ex-date fall in each parent's price matched the value handed to shareholders as new shares, so neither demerger created or destroyed wealth on the day. After listing, the market priced each business on its own. Vedanta Aluminium carried 7.15% of the book cost but 55.9% of the market value, while ice cream on its own was worth less than analysts had expected.

## Deliverables

| File | What it is |
|---|---|
| [`submission/1_Essay_Spinoffs_Vedanta_HUL.pdf`](submission/1_Essay_Spinoffs_Vedanta_HUL.pdf) | Final essay, 13 pages, Chicago footnotes ([Word version](submission/1_Essay_Spinoffs_Vedanta_HUL.docx)) |
| [`submission/2_PPT_Spinoffs_Vedanta_HUL.pdf`](submission/2_PPT_Spinoffs_Vedanta_HUL.pdf) | Final slide deck, 8 slides ([PowerPoint with speaker notes](submission/2_PPT_Spinoffs_Vedanta_HUL.pptx)) |
| [`docs/section_workings/`](docs/section_workings/) | One working file per essay section (Workings 1–5) and the full list of 52 sources |
| [`workings/workings.R`](workings/workings.R) | The essay's calculations, re-run in R ([output](workings/workings_output.txt)) |

## The deck

The slides follow a S.P.L.I.T. structure, one letter per slide: Structure, Purpose, Listing, Investor cost and Takeaways. An appendix traces every headline number back to a working and a source.

![All eight slides](assets/slides/deck_overview.jpg)

| Slide | Title |
|---|---|
| 1 | Spin-offs: a tool of corporate restructuring |
| 2 | Same legal tool, opposite results for shareholders |
| 3 | Both used a court-approved, tax-neutral 1:1 share swap |
| 4 | Vedanta chose to split while HUL's parent decided for it |
| 5 | Vedanta holders gained 18.5% while Kwality Wall's fell 26% on debut |
| 6 | Books split cost at book value while markets price the future |
| 7 | Vedanta's split created value while HUL's has not yet |
| 8 | Appendix: every number traces to a working and a source |

The spot illustrations on slides 2, 3, 4, 6 and 7 are in [`assets/illustrations/`](assets/illustrations/). Some were generated in Figma and the rest were drawn with [`draw_spot_illustrations.py`](assets/illustrations/draw_spot_illustrations.py) (Python and cairo).

## Charts

Every chart in the essay and the deck is drawn in R with ggplot2 from the CSV files in `data/`. Nothing was drawn by hand.

**Essay figures** (`R/01–12_*.R` → `figures/`)

| File | Section | What it shows |
|---|---|---|
| `fig1_demerger_flow.png` | 1. Introduction | How a demerger works |
| `fig2_group_structure.png` | 2. Reasons | Group structure after each demerger |
| `fig3a_timeline_vedanta.png` | 2.1 | Vedanta's timeline |
| `fig3b_timeline_hul.png` | 2.2 | HUL's timeline up to Magnum's open offer |
| `fig4_vedanta_value.png` | 3.1 | One Vedanta share, ₹787.50 before and ₹933 after |
| `fig5_kwil_listing.png` | 3.2 | KWIL listing against its reference price |
| `fig6_cost_apportionment.png` | 4 | How the original cost was split |
| `fig7_book_vs_market.png` | 4 | Book value share against market value share |
| `fig8_takeaways.png` | 5 | Three lessons from the two cases |
| `fig9_numbers_strip.png` | 3 | The two spin-offs in numbers |
| `fig10_vrl_debt.png` | Working 2 | Gross debt of Vedanta Resources |
| `fig11_open_offer.png` | Working 3 | Magnum's open offer for Kwality Wall's |
| `fig12_networth_waffle.png` | Working 1 | How every ₹100 of a holder's cost was split |

**Slide charts** (`R/ppt2/` → `figures/ppt2/`). The final deck uses this set: Inter font, axis lines and gridlines, units on every axis, labels on the data and one callout per chart. Vedanta's companies share a palette of greens, checked for colour-blind separation, and HUL uses blue.

| File | Slide | What it shows |
|---|---|---|
| `case_value_waterfall.png` | 5 | What one original Vedanta share became |
| `case_kwil_price.png` | 5 | Kwality Wall's from reference price to open offer |
| `case_vrl_debt.png` | 4 | Vedanta Resources' gross debt, US$9.7 bn to US$4.8 bn |
| `case_cost_split.png` | 6 | Share of the original cost kept by each company |
| `case_book_market.png` | 6 | Book value share against market value share |

An earlier slide set is kept in `R/ppt/` and `figures/ppt/`.

## How to reproduce

You need R 4.3 or later with `ggplot2`, `dplyr`, `readr`, `tidyr`, `forcats` and `ragg`, plus the Inter font.

```r
install.packages(c("ggplot2", "dplyr", "readr", "tidyr", "forcats", "ragg"))
```

From the repository root:

```bash
Rscript run_all.R
```

On Linux, set a UTF-8 locale so the rupee sign renders: `LC_ALL=C.UTF-8 Rscript run_all.R`. `session_info.txt` lists the package versions we used.

## Repository layout

```
submission/    final essay and deck (PDF, Word, PowerPoint)
docs/          section workings 1-5 and the full source list
data/          input CSVs; every row names its source
R/             one script per essay figure, plus ppt/ and ppt2/ for the slides
figures/       generated charts (PNG, 250 dpi)
workings/      workings.R and its output
assets/        slide previews and spot illustrations
run_all.R      rebuilds every figure and the workings
```

## Sources

Every CSV row names its source. The main ones are *Capital Market* (fortnightly issues, March to November 2026), *Mint* (Mumbai), Business Today, Business Standard, Moneylife, NewsBytes, Outlook Business, Upstox, FoodNavigator, Angel One, The Week, FilingReader (BSE filings), NSE notices and the Kwality Wall's letter of offer. The full bibliography is at the end of the essay, and `docs/section_workings/Sources_List_All.docx` lists all 52 sources.

Prices are as reported and were not independently verified. The ₹787.50 and ₹933 figures come from different dates, so part of the 18.5% change reflects general market movement.

## Team

| Roll no. | Name |
|---|---|
| 5804 | Nikhilranjan Manishkumar Jha |
| 5821 | Piyush Vilas Gharte |
| 5822 | Chandan Pavan Tejnani |
| 5852 | Parth Rathod |
| 6033 | Nikhil Sahoo |

## Citation

Tejnani, C., Gharte, P., Jha, N., Rathod, P., & Sahoo, N. (2026). *Spin-offs as a tool of corporate restructuring: Vedanta and HUL* [Data, R code and figures]. GitHub. https://github.com/tejnanichandan-ctrl/spinoffs-vedanta-hul

## License

Code is released under the [MIT License](LICENSE). The essay and slides are the authors' coursework; please cite them if you reuse any part.
