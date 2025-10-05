# 🧫 Day-7 Blastocyst Culture & Euploid FET — Lightweight R Pipeline

**Project:** *Culturing blastocysts to day 7 of development yields decreased odds of live birth following euploid frozen embryo transfer.*  
**Venue:** ASRM Abstract (Fertility & Sterility — Abstracts Supplement), Vol. 122, Issue 4, E285 (Oct 2024)

This repository provides a **lightweight, reproducible R workflow** mirroring the statistical analysis logic used for the abstract.  
It is intentionally minimal and **ships no patient-level data** — suitable for public GitHub and hiring portfolio review.

> Run scripts in order under `R/models/` (01 → 04) after pointing `config/config.yml` to your local column names.

## Folder Layout
```
R/
  functions/          # helpers (formatting, utilities)
  models/             # 01_cleaning, 02_table1, 03_glmer, 04_export
config/
  config.yml          # variable mappings and toggles
data/                 # empty, git-ignored
outputs/
  figures/            # generated plots
  tables/             # model summaries / table 1
```

## Dependencies (suggested)
```r
install.packages(c("tidyverse","lme4","broom.mixed","readr","yaml","gt","janitor"))
```

## Disclaimer
- This is a simplified skeleton for **reproducibility and code style**.  
- Replace placeholder variable names in `config/config.yml` to match your local data.  
- No PHI or patient-level data are included.
