# Replication package

### Oil Price Shocks, Fiscal Balance, and Public Investment in Ecuador, 2015–2025

**Xavier Jiménez-Albán**¹ — ORCID [0000-0002-7227-9392](https://orcid.org/0000-0002-7227-9392)
**Luis Urquiza-Aguiar**² — ORCID [0000-0002-6405-2067](https://orcid.org/0000-0002-6405-2067)

¹ Independent Researcher, Quito 170000, Ecuador
² Carrera de Software, Facultad de Ingeniería y Ciencias Aplicadas, Universidad de las Américas (UDLA), Quito 170000, Ecuador

Published in *Economies* **2026**, *14*(12), 622. https://doi.org/10.3390/economies14120622

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24120407.svg)](https://doi.org/10.5281/zenodo.24120407)

---

## Overview

This package reproduces **every table, figure and statistic** reported in the
article. The analysis estimates a three-variable VAR on monthly Ecuadorian data
(WTI crude oil price, Non-Financial Public Sector fiscal balance, NFPS public
investment) for January 2015 – November 2025, with month-of-year dummies and a
linear trend; extends it with four-variable VARs that add NFPS oil revenue,
total revenue, fuel imports or, through January 2025, the net cost of imported
fuels, and with quarterly and annual checks on the fuel-subsidy offset and on Article 286, which use the official
annual subsidy and the budget accounts of the Ministry of Economy and Finance; checks it against alternative treatments of seasonality and of
the deterministic components; and complements it with Local Projections
estimated with Newey–West HAC standard errors, in symmetric, asymmetric and
state-dependent (by administration) form.

The analysis is contained in a single R Markdown document. Knitting that
document in full, in one R session, regenerates the results. The analysis
datasets are built from the raw source files by a short script, so the
whole chain from the downloaded files to the published tables runs without any
manual step. Expected run time is **under three minutes**
on a current laptop.

## Contents

```
.
├── README.md                    This file
├── CITATION.cff                 Citation metadata (GitHub "Cite this repository")
├── LICENSE                      MIT License — applies to the code
├── LICENSE-DATA.md              Terms for the data files — applies instead of MIT
├── .zenodo.json                 Archive metadata for Zenodo
├── .gitignore                   Keeps knit by-products out of the archive
├── ecuador-oil-fiscal-replication.Rproj   RStudio project; open this first
│
├── code/
│   ├── oil_price_shocks_analysis.Rmd   The analysis
│   ├── build_dataset.R                 Builds the analysis datasets from data/raw/
│   ├── references.bib                  Bibliography for the analysis document
│   └── session-info.txt                R and package versions used
│
├── data/
│   ├── analysis/
│   │   ├── ecuador_oil_fiscal_monthly_2015_2025.csv        Monthly dataset of the models
│   │   ├── ecuador_fuel_net_cost_monthly_2015_2025.csv     Fuel-subsidy test, monthly
│   │   ├── ecuador_fuel_net_cost_quarterly_2015_2025.csv   Fuel-subsidy check, quarterly
│   │   ├── ecuador_nfps_annual_2015_2025.csv               Article 286 check, annual
│   │   └── ecuador_official_annual_2015_2025.csv           Official subsidy and budget accounts
│   └── raw/
│       ├── bce_fuel_trade_cumulative.csv  Net cost of imported fuels, from BCE bulletins
│       ├── bce_fuel_trade_monthly.csv  The same, monthly through January 2025
│       ├── bce_fuel_subsidy_annual.csv Official fuel subsidy, from BCE publications
│       ├── mef_fiscal_rule_annual.csv  Compliance table of Article 286, from MEF reports
│       ├── mef_investment_plan_by_source.csv  Investment plan by source, from MEF reports
│       ├── MCOILWTICO.csv              WTI, monthly average (EIA via FRED), as downloaded
│       ├── OperSPNF_DOLARES.xlsx       NFPS operations (BCE Table 2.2.1), as downloaded
│       └── README.md                   What each file is and what it supports
│
└── output/
    └── oil_price_shocks_analysis.pdf   Knitted document: the expected result
```

## Data availability

All data used in this article are **publicly available** and are redistributed
here. No proprietary, licensed or confidential data are involved, and no data
are withheld.

| Series | Producer | Access |
|---|---|---|
| WTI crude oil price, monthly average spot, USD/barrel | U.S. Energy Information Administration | <https://www.eia.gov>; FRED series `MCOILWTICO` (accessed September 2026) |
| NFPS total revenue, oil revenue, fuel imports, public investment and overall fiscal balance, millions of USD | Banco Central del Ecuador | *Boletín de Información Estadística Mensual*, Table 2.2.1, <https://www.bce.fin.ec> (accessed April 2026) |
| Net cost of imported fuels, thousands of USD, cumulative within each year | Banco Central del Ecuador, from EP Petroecuador | *Boletín Analítico del Sector Petrolero* (formerly *Reporte del Sector Petrolero*), <https://contenido.bce.fin.ec/documentos/Estadisticas/Hidrocarburos/> (accessed October 2026) |
| Net cost of imported fuels, thousands of USD, monthly, January 2015 to January 2025 | Banco Central del Ecuador, from EP Petroecuador | *Cifras del Sector Petrolero Ecuatoriano*, issues 97 to 216, <https://contenido.bce.fin.ec/documentos/Estadisticas/Hidrocarburos/> (accessed October 2026) |
| Official fuel subsidy, millions of USD, annual, 2010 to 2025 | Banco Central del Ecuador, from the Ministerio de Economía y Finanzas and EP Petroecuador | Note of 18 June 2024 and analysis of the 2026 budget proforma, <https://www.bce.fin.ec> (accessed October 2026) |
| Compliance table of Article 286 and Annual Investment Plan by source of funding, millions of USD, annual | Ministerio de Economía y Finanzas | Annual budget execution reports, 2015 to 2025, <https://www.finanzas.gob.ec> (accessed October 2026) |

The fiscal series come from a single download of the BCE table, so they
share one vintage. BCE series are subject to later revision; this package fixes
the vintage on which the published results rest, and a reader downloading the
series today may obtain revised values.

### Provenance of the analysis dataset

The five files of `data/analysis/` are the files the analysis reads. They are
built from the seven raw files by `code/build_dataset.R`:

```r
setwd("code"); source("build_dataset.R")
```

The WTI series is taken as published by the EIA (monthly average of
trading-day spot prices). The fiscal series are read from the BCE table by their
transaction code (1 total revenue, 11 oil revenue, 221 investment in
non-financial assets, 3 overall balance, and the others listed in
`data/raw/README.md`) and rounded to one decimal, the
precision at which the bulletin reports them. Running the script reproduces the
distributed CSV files exactly.

The oil-revenue share quoted in the introduction of the article (oil revenue
over total revenue, by calendar year) is computed by the analysis document from
these same monthly series.

## Data dictionary

`data/analysis/ecuador_oil_fiscal_monthly_2015_2025.csv` — 131 rows, 7 columns.

| Column | Type | Units | Description |
|---|---|---|---|
| `date` | ISO date | — | First day of the observation month, `2015-01-01` to `2025-11-01` |
| `wti_usd_bbl` | numeric | USD per barrel | West Texas Intermediate crude oil, monthly average spot price |
| `nfps_investment_musd` | numeric | Millions of USD | NFPS investment, accrual basis (*devengado*), expenditure on non-financial assets |
| `nfps_balance_musd` | numeric | Millions of USD | NFPS overall fiscal balance (*Resultado Global*) |
| `nfps_revenue_musd` | numeric | Millions of USD | NFPS total revenue (*Total Ingresos*), cash basis |
| `nfps_oil_revenue_musd` | numeric | Millions of USD | NFPS oil revenue (*Ingresos Petroleros*), cash basis |
| `nfps_fuel_imports_musd` | numeric | Millions of USD | NFPS imports of refined fuels (*Importación de derivados*, code 232), gross cost |

The series are complete: 131 consecutive monthly observations, no missing
values, no duplicated periods, no gaps.

`data/analysis/ecuador_fuel_net_cost_quarterly_2015_2025.csv` — 44 rows, 4 columns.

| Column | Type | Units | Description |
|---|---|---|---|
| `quarter` | text | — | `2015Q1` to `2025Q4` |
| `wti_usd_bbl` | numeric | USD per barrel | Quarterly mean of the monthly WTI price; `2025Q4` averages October and November, where the WTI file ends |
| `nfps_oil_revenue_musd` | numeric | Millions of USD | NFPS oil revenue, quarterly column of Table 2.2.1 |
| `fuel_net_cost_musd` | numeric | Millions of USD | Import cost minus domestic sales of imported high-octane naphtha, diesel and LPG. It is not an estimate of the subsidy: it covers imported volumes only and assumes they are all sold domestically |

`data/analysis/ecuador_fuel_net_cost_monthly_2015_2025.csv` — 121 rows, 2 columns.
It is a separate file because the series ends in January 2025, ten months before
the main dataset.

| Column | Type | Units | Description |
|---|---|---|---|
| `date` | date | — | First day of the month, January 2015 to January 2025 |
| `fuel_net_cost_musd` | numeric | Millions of USD | Import cost minus domestic sales of imported high-octane naphtha, diesel and LPG |

`data/analysis/ecuador_nfps_annual_2015_2025.csv` — 11 rows, 9 columns. Fiscal
columns come from the annual columns of Table 2.2.1, which cover the whole of 2025.

| Column | Type | Units | Description |
|---|---|---|---|
| `year` | integer | — | 2015 to 2025 |
| `wti_usd_bbl` | numeric | USD per barrel | Mean of the monthly WTI price; 2025 averages January to November |
| `nfps_oil_revenue_musd` | numeric | Millions of USD | Oil revenue, code 11 |
| `nfps_nonoil_revenue_musd` | numeric | Millions of USD | Non-oil revenue, code 12 |
| `nfps_permanent_exp_musd` | numeric | Millions of USD | Permanent expenditure, code 21 |
| `nfps_investment_musd` | numeric | Millions of USD | Investment in non-financial assets, code 221 |
| `nfps_nonperm_exp_musd` | numeric | Millions of USD | Non-permanent expenditure, code 22 |
| `nfps_fuel_imports_musd` | numeric | Millions of USD | Imports of refined fuels, code 232 |
| `fuel_net_cost_musd` | numeric | Millions of USD | Net cost of imported fuels, full year |

`data/analysis/ecuador_official_annual_2015_2025.csv` — 11 rows, 12 columns. Official
figures, kept apart because they cover the General State Budget (PGE) and not the NFPS.

| Column | Type | Units | Description |
|---|---|---|---|
| `year` | integer | — | 2015 to 2025 |
| `fuel_subsidy_musd` | numeric | Millions of USD | Official fuel subsidy; includes an opportunity cost, and 2025 is a projected close |
| `permanent_revenue_musd` | numeric | Millions of USD | Accrued permanent revenue of the PGE |
| `permanent_expenditure_musd` | numeric | Millions of USD | Accrued permanent expenditure of the PGE |
| `permanent_balance_musd` | numeric | Millions of USD | Balance of the two |
| `permanent_balance_ex_cfdd_musd` | numeric | Millions of USD | The same without the fuel-import account (CFDD), which the table includes from 2016 to 2022 |
| `nonpermanent_revenue_musd` | numeric | Millions of USD | Accrued non-permanent revenue of the PGE |
| `nonpermanent_expenditure_musd` | numeric | Millions of USD | Accrued non-permanent expenditure of the PGE |
| `nonpermanent_balance_musd` | numeric | Millions of USD | Balance of the two |
| `plan_total_musd` | numeric | Millions of USD | Accrued Annual Investment Plan; empty before 2019 |
| `plan_debt_musd` | numeric | Millions of USD | Part funded by debt, sources 201, 202, 301 and 302 |
| `plan_fiscal_own_musd` | numeric | Millions of USD | Part funded by fiscal and institutional resources, sources 001 and 002 |

## Computational requirements

**Software.** R ≥ 4.1. Rendering to PDF additionally requires pandoc and a
LaTeX distribution with XeLaTeX; installing RStudio supplies pandoc.

**R packages.** `vars`, `tidyverse`, `knitr`, `kableExtra`, `bookdown`,
`rmarkdown`, `sandwich`, `tseries`, `urca`, `broom`, `purrr`, `readr`,
`ggplot2`, `withr`, `gridExtra`, and `readxl` for building the dataset.
`sandwich` supplies the Newey–West HAC covariance used by the Local
Projections; `withr` fixes the bootstrap seed of the robustness VARs (the
VAR(1), the four-variable VARs and the alternative deterministic
specifications) without altering the random-number stream of the rest of the
document; `gridExtra` arranges the two panels of Figure 9.

```r
install.packages(c("vars", "tidyverse", "knitr", "kableExtra", "bookdown",
                   "rmarkdown", "sandwich", "tseries", "urca", "broom", "withr",
                   "gridExtra", "readxl"))
```

**Versions used.** The published results were produced with R 4.3.3 on
`x86_64-pc-linux-gnu`. Exact package versions are recorded in
`code/session-info.txt`.

**Run time.** Under three minutes, dominated by the bootstrap confidence
intervals and the Monte Carlo power analysis.

## Instructions to replicators

1. Open `ecuador-oil-fiscal-replication.Rproj` in RStudio. This sets the working
   directory correctly; the code reads its input by a path relative to
   `code/`, so opening the `.Rmd` on its own also works.
2. Knit `code/oil_price_shocks_analysis.Rmd`, or equivalently:

   ```r
   rmarkdown::render("code/oil_price_shocks_analysis.Rmd")
   ```

3. Compare the result against `output/oil_price_shocks_analysis.pdf` and against
   the *Expected output* table below.

**Knit the complete document, in order, in a single R session.** The random
seed is set once (`set.seed(123)`, chunk `power-analysis`) and the bootstrap
confidence intervals reported downstream inherit that generator state. Running
individual chunks in isolation, or re-ordering them, produces different
bootstrap intervals. Executed as a whole document the results are
deterministic and reproduce the published tables exactly, including from a cold
cache.

## Expected output

All VARs and Local Projections below include month-of-year dummies and a
linear trend. Months follow the one-based convention of the article (Month 1
is the impact month); responses are in log points to a one-standard-deviation
WTI innovation.

| Model | Granger (p) | Peak Month | Peak Response | Significant months | Eff. obs. |
|---|---|---|---|---|---|
| VAR(2) — baseline | 0.0473 | 1 | 0.0663, 95% CI [0.0065, 0.1079] | 1–4 | 128 |
| VAR(2) — COVID dummy | 0.4005 | 1 | 0.0415 | 1 | 128 |
| VAR(12) — sensitivity | 0.0021 | 3 | 0.0743 | 1–4 | 118 |

With a separate dummy for each of March to June 2020 (chunk `covid-meses`): VAR(2),
joint Granger *p* = 0.98, not significant at any horizon (0.006 at Month 1, 0.004 at
Month 3); Local Projection, 0.009, 0.013, 0.062 and 0.074 at Months 1 to 4, not
significant at the 5% level (*p* = 0.21 at Month 3, 0.06 at Month 4); negative shocks,
0.123 at Month 1 (*p* = 0.022); Moreno, significant only at Month 4 (0.196, *p* =
0.021); oil-revenue system, WTI → revenue *p* = 0.012 and revenue → balance *p* = 0.11.

Four-variable VAR(2) systems, ordering WTI, revenue, balance, investment. The
Granger rows are F tests restricted to a single equation; the revenue response
is cumulative:

| Statistic | Oil revenue | Oil revenue and COVID dummy | Total revenue |
|---|---|---|---|
| WTI → revenue equation (p) | < 0.001 | 0.002 | < 0.001 |
| Revenue → balance equation (p) | 0.035 | 0.045 | 0.255 |
| Revenue → investment equation (p) | 0.889 | 0.718 | 0.626 |
| Revenue, cumulative response at Month 3 | 0.130 [0.070, 0.169] | 0.062 [0.025, 0.088] | 0.054 [0.027, 0.073] |
| Investment, response at Month 3 | 0.067 [0.012, 0.113] | −0.004 [−0.032, 0.033] | 0.069 [0.014, 0.112] |
| Investment, significant months | 1–3 | 1 | 1–4 |

Four-variable system with fuel imports in place of oil revenue: WTI → fuel imports
*p* = 0.16; fuel imports → investment *p* = 0.90; cumulative response of fuel imports
at Month 3, −0.019 (not significant at any horizon); investment at Month 3, 0.066,
significant in months 1–4.

Net cost of imported fuels: USD 16.2 billion over 2015–2025, 12.3% of oil revenue
(from 4.9% in 2020 to 19.9% in 2015); correlation with WTI 0.82 across years and
0.79 across quarters; 0.31 dollars per additional dollar of oil revenue (s.e. 0.06),
0.18 in first differences (s.e. 0.04); USD 38.8 million of oil revenue (s.e. 5.0) and
USD 14.9 million of net cost (s.e. 1.7) per dollar of the quarterly WTI price.

Monthly net cost, February 2015 to January 2025, four-variable system in first
differences: ADF *p* = 0.33 and KPSS 0.52 in levels; response to a WTI shock, USD
18.0 million on impact and a cumulative USD 25.6 million at Month 3 [12.1, 33.1],
significant in months 1–13; Local Projection, USD 16.9 million on impact, significant
in months 1–4; WTI → net cost *p* = 0.14; net cost → investment *p* = 0.29; net cost →
balance *p* = 0.50; investment at Month 3, 0.075 [0.012, 0.119], significant in months
1–4, against 0.071 and the same months in the three-variable VAR on the same sample.
In levels: net cost → balance *p* = 0.03; net cost → investment *p* = 0.36. Monthly
regressions: 0.22 dollars per dollar of oil revenue (s.e. 0.04), 0.03 in first
differences (s.e. 0.02), and 0.37 through the WTI price.

Official fuel subsidy: USD 28.9 billion over 2015–2025, 22.0% of oil revenue (from 13.8%
in 2020 to 35.2% in 2015); correlation 0.86 with WTI and 0.96 with the net cost of
imported fuels; 0.24 dollars per additional dollar of annual oil revenue (s.e. 0.06),
0.39 with a linear trend (s.e. 0.07) and 0.38 in first differences (s.e. 0.07).

Article 286 in the General State Budget: permanent revenue above permanent expenditure
in 7 of 11 years, and below it in 2019, 2020, 2023 and 2025, by USD 0.4 to 2.5 billion,
with the same signs without the CFDD; non-permanent revenue below non-permanent
expenditure in all 11 years, by USD 1.6 to 7.4 billion; Annual Investment Plan, 2019–2025,
funded 76% to 93% by debt and 1% to 10% by fiscal and institutional resources. In the
consolidated NFPS: non-oil revenue falls short of permanent expenditure in all 11 years,
by USD 2.1 to 10.8 billion; oil revenue exceeds non-permanent expenditure from 2018 to
2025, by 9% to 53% of oil revenue, and net of fuel imports only in 2022 and 2024.

Treatment of seasonality and of the deterministic components (response of
investment at Month 3; LP *p*-value in parentheses):

| Specification | VAR(2) | VAR significant months | LP | LP significant months |
|---|---|---|---|---|
| Baseline: month dummies and linear trend | 0.065 | 1–4 | 0.074 (0.024) | 1–4 |
| No month dummies or trend | 0.118 | 3–4 | 0.131 (0.002) | 3–4, 6–8, 11 |
| Month dummies, no trend | 0.076 | 1–4 | 0.090 (0.005) | 1–6 |
| STL seasonal adjustment and linear trend | 0.064 | 1–3 | 0.073 (0.010) | 1–4 |
| Month dummies, trend, and break (May 2019) | 0.054 | 1–3 | 0.071 (0.012) | 2–4 |
| Fiscal variables in first differences (cumulative) | 0.092 | 1–13 | 0.099 (0.001) | 1–7, 9–13 |

Local Projections, Newey–West HAC standard errors at bandwidth *h*+1:

| Quantity | Month | Value |
|---|---|---|
| Symmetric LP, response (rescaled to a one-SD WTI innovation) | 3 | 0.074, 95% CI [0.010, 0.137], *p* = 0.024; significant in months 1–4 |
| Asymmetric LP, response to a negative shock | 1 and 2 | −0.156 and −0.154, significant |
| Asymmetric LP, response to a positive shock | 1 and 2 | −0.090 and −0.061, not significant |
| Wald test of symmetry (H₀: β⁺ = β⁻), rejecting at 5% | 1 and 2 | *p* = 0.012 and *p* = 0.047; smallest Holm-adjusted *p* = 0.159 |
| LP by administration, Moreno | 3 | 0.104, *p* = 0.005; significant in months 1–4 |
| LP by administration, Lasso/Noboa | 3 | 0.031, *p* = 0.456; not significant at any month |
| Wald test Moreno = Lasso/Noboa, rejecting at 5% | 1, 2 and 10 | smallest Holm-adjusted *p* = 0.326 |

If your run reproduces these tables, the environment is correct.

The asymmetry and the difference between administrations are rejected only
pointwise: neither survives the Holm adjustment for the thirteen horizons
tested. The article reports them as suggestive, not as statistically
established.

## List of tables and figures

Every exhibit in the article is produced by a named chunk of
`code/oil_price_shocks_analysis.Rmd`. Table and figure numbers are those of the
published article.

| Exhibit | Title | Chunk |
|---|---|---|
| Table 1 | Variables, sources, and transformations | `tabla-variables` |
| Table 2 | Descriptive statistics of transformed series | `tabla-descriptiva` |
| Table 3 | Pairwise correlations of VAR-transformed variables | `tabla-correlacion` |
| Table 4 | FEVD: share of forecast variance of log public investment | `fevd-table` |
| Table 5 | Model comparison: peak response to a WTI shock | `tabla-comparacion-chunk` |
| Table 6 | Robustness to the treatment of seasonality and of the deterministic components | `deterministas`, `tabla-deterministas` |
| Table 7 | Tests of the fiscal channel: four-variable VAR(2) systems | `var4-datos`, `tabla-var4` |
| Table 8 | Official fuel subsidy and budget accounts, 2015–2025 | `offset-datos`, `tabla-oficial` |
| Table 9 | Presidential sub-periods for heterogeneity analysis | `tabla-subperiodos` |
| Table 10 | State-dependent Local Projections by administration | `tabla-lp-regimen` |
| Table A1 | Unit-root analysis summary, raw and seasonally adjusted series | `prueba-adf`, `kpss-test`, `za-test`, `unit-root-sa`, `adf-vals` |
| Table A2 | Lag-order selection criteria | `tabla-rezagos` |
| Table A3 | VAR(2) vs VAR(12) diagnostics | `diagnostico-var` |
| Figure 1 | The fiscal channel tested and the evidence on each link | `fig-transmission` |
| Figure 2 | WTI price, fiscal balance and public investment, 2015–2025 | `fig-series-plot` |
| Figure 3 | IRF: public investment to a WTI shock | `irf-wti-plot` |
| Figure 4 | IRF: public investment to a fiscal balance shock | `irf-bal-plot` |
| Figure 5 | Symmetric Local Projections | `lp-symmetric-plot` |
| Figure 6 | Asymmetric Local Projections | `lp-asymmetric-plot` |
| Figure 7 | IRF, VAR(2) with COVID-19 dummy | `irf-covid-fig-plot` |
| Figure 8 | IRF, VAR(12) sensitivity specification | `irf-var12-fig-plot` |
| Figure 9 | IRFs, four-variable VAR(2) with NFPS oil revenue | `irf-var4-plot` |
| Figure 10 | State-dependent Local Projections by administration | `lp-regimen-plot` |

Supporting chunks that compute quantities quoted in the prose rather than
producing an exhibit: `power-analysis` (Monte Carlo power), `estimacion-var`,
`diagnostico-var`, `irf-base-vals`, `lp-estimation`, `lp-asym-summary`,
`seleccion-rezagos`, `rezagos-vals`, `var-covid`, `irf-covid-vals`, `var12`,
`irf-12-vals`, `covid-meses` (one dummy per month of March-June 2020), `var1` (VAR(1) and
one-lag Local Projection), `offset-datos` (quarterly and annual checks), `neto-mensual`
(monthly net cost) and `lp-regimen`.

## Conventions used in the article

**Peak Month** follows a one-based convention: Month 1 denotes the impact month
(horizon *h* = 0). A peak at Month 3 therefore corresponds to
*h* = 2.

**Peak Response** is the change in log public investment, in log points,
following a one-standard-deviation WTI shock, measured at the month of greatest
absolute magnitude.

**Effective observations** are those available to the VAR(2) after
first-differencing and lag initialization: 128 for the full sample. The
administration-level estimates use the full sample; the late-Correa, Moreno and
Lasso–Noboa administrations cover 28, 48 and 54 of its months.

## How to cite

Version 3.1.0 of this package is archived on Zenodo and is the version that
produced the results reported in the article:

> Jiménez-Albán, X., & Urquiza-Aguiar, L. (2026). *Replication package for
> "Oil Price Shocks, Fiscal Balance, and Public Investment in Ecuador,
> 2015-2025"* (Version 3.1.0) [Software]. Zenodo.
> <https://doi.org/10.5281/zenodo.24120407>

Please cite the article as well when you use this package, and cite the original
data producers — the U.S. Energy Information Administration, the Banco Central
del Ecuador and the Ministerio de Economía y Finanzas — when you use the underlying series. Machine-readable citation
metadata is in `CITATION.cff`.

The archived version is fixed; this repository may receive later corrections, so
the two can differ. Cite the DOI above for the exact package behind the
published results.

## License

**Code** — MIT License, see `LICENSE`.
**Data** — see `LICENSE-DATA.md`. The data are redistributed from public
official sources and are not ours to license; cite the original producers.
