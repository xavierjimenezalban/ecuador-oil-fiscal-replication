# Raw source documents

`MCOILWTICO.csv` and `OperSPNF_DOLARES.xlsx` are **as downloaded from the
producer**: not modified and not renamed beyond their original filename.
`bce_fuel_trade_cumulative.csv`, `bce_fuel_trade_monthly.csv`, `bce_fuel_subsidy_annual.csv`,
`mef_fiscal_rule_annual.csv` and `mef_investment_plan_by_source.csv` are transcribed from
published documents. They are the sources of the analysis files, which `code/build_dataset.R` builds from them.

## `MCOILWTICO.csv`

U.S. Energy Information Administration, *Cushing, OK WTI Spot Price FOB*,
monthly average, USD per barrel, as distributed by FRED (Federal Reserve Bank of
St. Louis), series `MCOILWTICO`, January 2015 to November 2025. Downloaded from
<https://fred.stlouisfed.org/series/MCOILWTICO> in September 2026. It is the
monthly average of the daily series `DCOILWTICO` computed by the EIA over
trading days, and it is used as published.

## `OperSPNF_DOLARES.xlsx`

Banco Central del Ecuador, *Boletín de Información Estadística Mensual*, **Table
2.2.1 — Operaciones del Sector Público No Financiero** (*base devengado*),
millions of USD, with annual, quarterly and monthly columns from 2012 to January
2026. As note (2) of the table states, revenue is recorded on a cash basis and
expenditure, except interest, on an accrual basis. Downloaded from
<https://www.bce.fin.ec> in April 2026. The analysis dataset takes five of its
rows, identified by their transaction code: `1` total revenue, `11` oil revenue
(*Ingresos Petroleros*), `232` fuel imports (*Importación de derivados*), `221`
investment in non-financial assets and `3` overall balance (*Resultado Global*).
The annual file adds codes `12` non-oil revenue, `21` permanent expenditure and `22`
non-permanent expenditure, from the annual columns, and the quarterly file takes code `11` from the quarterly columns.
All of them come from this single download,
so they share one vintage. The oil-revenue share quoted in the introduction of
the article is computed from rows `11` and `1`. Recent months are flagged `(p)`
as provisional.

## `bce_fuel_trade_cumulative.csv`

Banco Central del Ecuador, *Boletín Analítico del Sector Petrolero* (formerly
*Reporte del Sector Petrolero*), table *Ingresos y egresos por comercialización de
derivados*, source EP Petroecuador. Bulletins downloaded in October 2026 from
`https://contenido.bce.fin.ec/documentos/Estadisticas/Hidrocarburos/<bulletin>.pdf`,
where `<bulletin>` is the value of the last column.

Each row is one cumulative figure, in thousands of USD: `year`, `period` (`Q1`,
`H1`, `9M` or `12M`, counted from January), `cost_kusd` (total import cost),
`sales_kusd` (total domestic sales), `difference_kusd` (sales minus cost) and
`bulletin`. High-octane naphtha, diesel and LPG are covered. The BCE states that
this is not an estimate of the fuel subsidy: it uses imported volumes only and
assumes that they are all sold domestically.

Each figure is taken from the most recent bulletin that reports it as a cumulative
figure, so revisions published within two years are included. Three cases need care.
`ASP202602` reports April to June alone and is not used. `ASP201803`, `ASP201904` and
`ASP202104` print the wrong months in their headings; their periods (`Q1`, `H1` and
`12M`) were confirmed against later bulletins. Quarterly values are differences of consecutive
cumulative figures, so a revision to an earlier quarter falls in the quarter of the
later bulletin.

## `bce_fuel_trade_monthly.csv`

Banco Central del Ecuador, *Cifras del Sector Petrolero Ecuatoriano*, first page, rows
*Costos Totales Importaciones* and *Ingresos Totales Ventas Internas* of the block on
domestic sales of imported fuels, source EP Petroecuador. Bulletins downloaded in
October 2026 from
`https://contenido.bce.fin.ec/documentos/Estadisticas/Hidrocarburos/cspe<year><number>.pdf`.
The `bulletin` column gives `cspe` and the number; the year in the file name is the
year of publication and does not always match the data.

Each row is one month, in thousands of USD: `year`, `month`, `cost_kusd`, `sales_kusd`
and `bulletin`. Each bulletin reports two consecutive months, and each figure is taken
from the last bulletin that reports it. The months of every bulletin were confirmed
against its printed table; the heading of number 146 misprints its period. Later
monthly figures are not available: number 216, for December 2024 and January 2025, is
the last one found, and the quarterly bulletins of 2025 do not give the months. The BCE
states here too that the figures are not an estimate of subsidies.

Added up, the months give an annual net cost within 0.7% of
`bce_fuel_trade_cumulative.csv`, except in 2019 (USD 51 million, 4.1%) and 2020
(USD 26 million, 6.6%). Those differences lie in the import cost. The figures are used
as published.

## `bce_fuel_subsidy_annual.csv`

The official annual fuel subsidy, in millions of USD: `year`, `gasoline_musd`,
`other_fuels_musd`, `total_musd`, `status` and `source`.

2010 to 2023 come from the data table of Figure 1 of the BCE note of 18 June 2024,
*Nuevo esquema de precios para las gasolinas y compensación a grupos vulnerables*
(<https://www.bce.fin.ec/nuevo-esquema-de-precios-para-las-gasolinas-y-compensacion-a-grupos-vulnerables-un-paso-necesario-hacia-la-mejora-medioambiental-fiscal-y-social/>),
source Ministerio de Economía y Finanzas, provisional figures. The figure is an image;
its values add up to USD 53,924 million, against the USD 53,922 million stated in the note.
2024 and 2025 come from Table 20 of the BCE's *Análisis de la Proforma del Presupuesto
General del Estado -- Año 2026*, November 2025
(<https://contenido.bce.fin.ec/documentos/Administracion/ProformaPresupuesto_112025.pdf>),
source Ministerio de Economía y Finanzas and EP Petroecuador. There `other_fuels_musd` adds
up diesel, fuel oil, LPG, residues and others. The figure for 2025 is the close projected
in the proforma of August 2025, not a final result; Figure 13 of the same document repeats
the figures for 2022 and 2023.

The BCE defines the estimate as total domestic sales less the costs of producing, marketing
and importing fuels, with deliveries to refineries valued at the export price of crude. It
therefore includes an opportunity cost and is not a cash flow. We did not find a monthly or
quarterly official series.

## `mef_fiscal_rule_annual.csv`

The table *Cumplimiento Regla Fiscal del Presupuesto General del Estado*, on an accrual
basis, in millions of USD, as printed in the annual budget execution reports of the
Ministerio de Economía y Finanzas: permanent and non-permanent revenue and expenditure,
their balances and the overall balance. `report` and `table` give the source of each row.
`cfdd_in_table` says whether the row includes the *Cuenta de Financiamiento de Derivados
Deficitarios* (CFDD), and `cfdd_revenue_musd` and `cfdd_expenditure_musd` give the account's
accrued revenue and expenditure, from the tables and text of the same reports.

The table covers the General State Budget, which excludes social security, public
enterprises and subnational governments. Four cases need care.

- 2015 excludes the CFDD, as the table's note says. 2016, 2019, 2020, 2021 and 2022 include
  it, as their notes say. 2017 and 2018 carry no note, but their revenue equals the total
  excluding the CFDD, as stated in the same reports, plus the account's revenue.
- Executive Decree 548 of 30 August 2022 moved the account to EP Petroecuador, so it is
  outside the budget from 2023. The 2023 report repeats the figures for 2022 with a note
  saying that they exclude the account, whereas the 2022 report prints the same figures with
  a note saying that they include it. We follow the 2022 report, whose text gives the
  account's revenue and expenditure.
- For 2020 the non-permanent rows come from Cuadro 12 of the 2021 report. Cuadro 5 of the
  2020 report leaves the Annual Investment Plan out of those rows, so they do not add up
  to its own overall balance. The permanent rows are the same in both.
- The text of the 2023 report gives a permanent deficit of USD 2,545.66 million; the table gives
  USD 2,545.40 million, which is what its rows add up to and what is used here.

Reports, all accessed in October 2026:

- 2015: <https://www.finanzas.gob.ec/wp-content/uploads/downloads/2016/04/Informe-Ejecuci%C3%B3n-Ejercicio-Fiscal-2015.pdf>
- 2016: <https://www.finanzas.gob.ec/wp-content/uploads/downloads/2017/11/Informe-Ejec-PGE-2016..compressed.pdf>
- 2017: <https://www.finanzas.gob.ec/wp-content/uploads/downloads/2018/05/Informe-ejecuci%C3%B3n-presupuestaria-2017.pdf>
- 2018: <https://www.economicoproductivo.gob.ec/wp-content/uploads/downloads/2019/04/Informe-de-ejecucion-presupuestaria-anual-2018.pdf>
- 2019: <https://www.finanzas.gob.ec/wp-content/uploads/downloads/2020/04/Inf_ejec.presupuestaria_2019.pdf>
- 2020: <https://www.finanzas.gob.ec/wp-content/uploads/downloads/2021/03/Informe-Ejecucion-Presupuestaria-2020.pdf>
- 2021: <https://www.economicoproductivo.gob.ec/wp-content/uploads/downloads/2022/03/Informe-Ejecucion-PGE_2021_VF31032022.pdf>
- 2022: <https://www.economicoproductivo.gob.ec/wp-content/uploads/downloads/2023/02/Informe_Ejecucion_PGE_2022.pdf>
- 2023: <https://www.economicoproductivo.gob.ec/wp-content/uploads/downloads/2024/02/Informe_ejecucion_PGE_ene_dic_4to-trim_2023_vf-1.pdf>
- 2024: <https://www.finanzas.gob.ec/wp-content/uploads/downloads/2025/02/Informe_Ejecuci%C3%B3n_Presupuestaria_anual_y_IV_trim_2024-1.pdf>
- 2025: <https://www.finanzas.gob.ec/wp-content/uploads/downloads/2026/02/Informe_Ejecucion_Presupuestaria_anual_y_IV_trim_2025_.pdf>

## `mef_investment_plan_by_source.csv`

The accrued Annual Investment Plan (*Plan Anual de Inversiones*, PAI) by source of funding,
in millions of USD, from the same reports: `year`, `source_codes`, `group`, `accrued_musd` and
`report`. A row with `group` equal to `total` carries the total printed in the table, and
the other rows add up to it within USD 0.03 million. The groups are `external_debt` (sources
201 and 202), `domestic_debt` (301 and 302), `fiscal_own` (001 and 002), `advances` (998) and
`other` (003, 006 and 701).

- 2019 comes from the text of section 5.4 of the report, which gives groups and not sources.
- 2020 to 2025 come from the tables named in `report`. 2020 comes from the 2021 report, which
  gives each source.
- 2021 comes from Cuadro 38 of the 2022 report, which excludes the *Programa de preservación
  de capital*, as do the tables for 2022 to 2025. That program pays mainly debt amortization.
  The 2021 report includes it, for a total of USD 6,401.26 million. The project tables of the
  2019 and 2020 reports do not list the program.
- The series starts in 2019 because earlier reports include credit in source 001: the note
  to Cuadro 54 of the 2018 report says so, and the tables list no separate debt sources.

The source is a budget label: it does not trace the use of any particular dollar. Source
001 pools tax revenue and oil rent. The plan covers the General State Budget, contains
social programs and excludes capital transfers to subnational governments, so it is not
the NFPS investment series of the models.
