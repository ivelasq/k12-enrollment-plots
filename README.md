# K-12 Enrollment Plots

Visualizations of U.S. public K-12 enrollment by race/ethnicity and state, based on data from the [National Center for Education Statistics (NCES)](https://nces.ed.gov/). The tables are available from the [Digest of Education Statistics](https://nces.ed.gov/programs/digest/index.asp).

## Overview

Each edition of the plot shows the percentage distribution of student enrollment across seven racial/ethnic categories for all 50 states, D.C., and the U.S. national total. States are sorted by the proportion of White students (ascending), producing a stacked horizontal bar chart that makes cross-state demographic patterns easy to compare.

Three editions have been produced: **2018**, **2020**, and **2022**.

## Data Source

Raw data comes from NCES Digest of Education Statistics tables:

- **`tabn203.20`** — Total enrollment by state and year (actual and projected)
- **`tabn203.70`** — Percentage distribution of enrollment by race/ethnicity and state

Raw files are stored in `data/raw/<year>/` and processed outputs in `data/processed/<year>/`.

## Project Structure

```
code/
  <year>/
    code.R        # Reads and cleans raw Excel files, outputs processed CSVs
    functions.R   # ggplot2 theme and color palette for that edition
    plots.R       # Builds and saves the plot

data/
  raw/<year>/     # Source Excel files from NCES (not modified)
  processed/<year>/
    state_enroll_wide_<year>.csv   # One row per state, all variables as columns
    state_enroll_long_<year>.csv   # Pivoted format used for plotting

output/
  <year>/
    plot_<year>.png
```

## Workflow

1. Run `code/<year>/code.R` to process the raw Excel files into CSVs.
2. Run `code/<year>/plots.R` to generate and save the plot.

Each script uses `here::here()` for paths, so it should work as long as the project root is set correctly.

## Notes

- Raw Excel files from NCES can contain **non-breaking spaces** (Unicode `\u00a0`) in state name cells, which must be removed before joining tables. Regular `trimws()` does not catch these — use `stringr::str_remove_all(State, "\u00a0")` first.
- The enrollment file includes both **actual and projected** columns for recent years. Select the actual columns only (the projected counterparts are `NA` for confirmed years).
- When saving plots with `showtext` at `dpi = "retina"` (320 DPI), add `showtext_opts(dpi = 320)` to prevent fonts from rendering smaller than intended.
- Color palettes vary by edition and are defined in `functions.R`. The 2022 palette is WCAG 1.4.11 compliant (≥ 3:1 contrast against white for all colors).

Developed with assistance from [Posit Assistant](https://posit.co/products/ai/), Claude Sonnet 4.6.
