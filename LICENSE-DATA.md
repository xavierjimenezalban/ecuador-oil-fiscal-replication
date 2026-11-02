# License and terms of use — data files

The code in this package is released under the MIT License (see `LICENSE`).
The **data files are covered by this notice instead**, because they are not our
original creation: they are redistributed from public official sources.

## Files covered

- `data/analysis/ecuador_oil_fiscal_monthly_2015_2025.csv`
- `data/analysis/ecuador_fuel_net_cost_monthly_2015_2025.csv`
- `data/analysis/ecuador_fuel_net_cost_quarterly_2015_2025.csv`
- `data/analysis/ecuador_nfps_annual_2015_2025.csv`
- `data/analysis/ecuador_official_annual_2015_2025.csv`
- `data/raw/bce_fuel_subsidy_annual.csv`
- `data/raw/bce_fuel_trade_cumulative.csv`
- `data/raw/bce_fuel_trade_monthly.csv`
- `data/raw/mef_fiscal_rule_annual.csv`
- `data/raw/mef_investment_plan_by_source.csv`
- `data/raw/MCOILWTICO.csv`
- `data/raw/OperSPNF_DOLARES.xlsx`

## Sources and rights

| Series | Producer | Terms |
|---|---|---|
| WTI crude oil spot price (`wti_usd_bbl`), and `MCOILWTICO.csv` | U.S. Energy Information Administration (EIA), via FRED | U.S. Government work; not subject to copyright protection in the United States. Freely reproducible. |
| NFPS revenue, oil revenue, fuel imports, investment and fiscal balance (`nfps_revenue_musd`, `nfps_oil_revenue_musd`, `nfps_fuel_imports_musd`, `nfps_investment_musd`, `nfps_balance_musd`), and `OperSPNF_DOLARES.xlsx` | Banco Central del Ecuador (BCE), *Boletín de Información Estadística Mensual* | Official statistics published for public use. Redistributed here unmodified in substance, for the sole purpose of reproducing the results of the accompanying article. |
| Net cost of imported fuels (`fuel_net_cost_musd`), `bce_fuel_trade_cumulative.csv` and `bce_fuel_trade_monthly.csv` | Banco Central del Ecuador (BCE), *Boletín Analítico del Sector Petrolero* and *Cifras del Sector Petrolero Ecuatoriano*, from EP Petroecuador | Public official statistics, redistributed on the same terms as the row above, with attribution to the producer. |
| Official fuel subsidy (`fuel_subsidy_musd`) and `bce_fuel_subsidy_annual.csv` | Banco Central del Ecuador (BCE), from the Ministerio de Economía y Finanzas and EP Petroecuador | Public official statistics, redistributed on the same terms as the row above, with attribution to the producer. |
| Compliance table of Article 286 and Annual Investment Plan by source (the other columns of `ecuador_official_annual_2015_2025.csv`, `mef_fiscal_rule_annual.csv` and `mef_investment_plan_by_source.csv`) | Ministerio de Economía y Finanzas del Ecuador (MEF), annual budget execution reports | Public official statistics, redistributed on the same terms as the row above, with attribution to the producer. |

We claim no ownership over the underlying series. To the extent that the
compilation and formatting of the analysis dataset constitute a
protectable contribution, we release that contribution under the
**Creative Commons Attribution 4.0 International (CC BY 4.0)** license:
<https://creativecommons.org/licenses/by/4.0/>

## How to cite the data

Cite the original producers, not this package, when citing the underlying
series. Cite this package (see `CITATION.cff`) when referring to the compiled
dataset or the analysis code.

## Accuracy and vintage

BCE fiscal series are subject to later revision. The figures distributed here
are the vintage accessed in April 2026 (a single download of Table 2.2.1) and,
for the net cost of imported fuels, the official subsidy and the budget accounts, the
documents accessed in October 2026. They are the vintage on which the
published results rest. A reader downloading the series today may obtain
revised values that do not reproduce the published tables exactly. This is a
property of the source, not an error in this package.
