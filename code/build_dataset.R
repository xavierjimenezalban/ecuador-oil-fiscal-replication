# Builds the five files of data/analysis/ from the raw source files in
# data/raw/: the monthly dataset of the VAR and LP models, the monthly,
# quarterly and annual files of the fuel-subsidy and Article 286 checks, and the
# annual file of official budget measures. Run from the code/ directory:
#
#   Rscript build_dataset.R
#
# Sources
#   data/raw/MCOILWTICO.csv       WTI spot price, monthly average, USD per
#                                 barrel (U.S. EIA via FRED, series MCOILWTICO).
#   data/raw/OperSPNF_DOLARES.xlsx Operations of the Non-Financial Public
#                                 Sector, accrual basis, millions of USD
#                                 (Banco Central del Ecuador).
#   data/raw/bce_fuel_trade_cumulative.csv
#                                 Import cost and domestic sales of imported
#                                 fuels, cumulative within each year, thousands
#                                 of USD, transcribed from the BCE petroleum-
#                                 sector bulletins (source EP Petroecuador).
#   data/raw/bce_fuel_trade_monthly.csv
#                                 The same two items, monthly, January 2015 to
#                                 January 2025, thousands of USD, transcribed
#                                 from the BCE monthly petroleum-sector figures.
#   data/raw/bce_fuel_subsidy_annual.csv
#                                 Official annual fuel subsidy, millions of USD,
#                                 transcribed from BCE publications (source MEF
#                                 and EP Petroecuador).
#   data/raw/mef_fiscal_rule_annual.csv
#                                 Compliance table of Article 286 for the General
#                                 State Budget, millions of USD, transcribed from
#                                 the annual reports of the Ministry of Economy
#                                 and Finance (MEF).
#   data/raw/mef_investment_plan_by_source.csv
#                                 Accrued Annual Investment Plan by source of
#                                 funding, millions of USD, 2019 to 2025,
#                                 transcribed from the same reports.
#
# The WTI series is used as published: EIA's own monthly average of
# trading-day spot prices. The fiscal series are read by their BCE transaction
# code, not by row position: 1 = total revenue, 11 = oil revenue, 221 =
# investment in non-financial assets, 3 = overall balance (Resultado Global).
# They are rounded to one decimal, the precision at which the BCE bulletin
# reports them.

suppressPackageStartupMessages({
  library(readxl)
  library(dplyr)
  library(readr)
})

inicio <- as.Date("2015-01-01")
fin    <- as.Date("2025-11-01")
meses  <- seq(inicio, fin, by = "month")

# ---- WTI ------------------------------------------------------------------
wti <- read_csv("../data/raw/MCOILWTICO.csv", show_col_types = FALSE) |>
  transmute(mes = observation_date, wti_usd_bbl = MCOILWTICO)

# ---- NFPS operations ------------------------------------------------------
spnf <- suppressMessages(suppressWarnings(
  read_excel("../data/raw/OperSPNF_DOLARES.xlsx", col_names = FALSE,
             .name_repair = "minimal")))
spnf <- as.data.frame(spnf)

# Monthly block: from the column headed "Mensual" to the last column. Month
# labels are Excel date serials for final data and text such as "nov-25(p)"
# for provisional months.
fila_bloque <- which(apply(spnf, 1, function(r) any(r %in% "Mensual")))[1]
col_ini     <- which(unlist(spnf[fila_bloque, ]) %in% "Mensual")
etiquetas   <- unlist(spnf[fila_bloque + 1, col_ini:ncol(spnf)])

abrev <- c(ene = 1, feb = 2, mar = 3, abr = 4, may = 5, jun = 6,
           jul = 7, ago = 8, sep = 9, oct = 10, nov = 11, dic = 12)
a_fecha <- function(x) {
  n <- suppressWarnings(as.numeric(x))
  if (!is.na(n)) return(as.Date(format(as.Date(n, origin = "1899-12-30"), "%Y-%m-01")))
  m <- regmatches(x, regexec("^([a-z]{3})-([0-9]{2})", x))[[1]]
  if (length(m) == 3 && m[2] %in% names(abrev))
    return(as.Date(sprintf("20%s-%02d-01", m[3], abrev[[m[2]]])))
  as.Date(NA)
}
fechas <- do.call(c, lapply(etiquetas, a_fecha))

serie <- function(codigo) {
  fila <- which(trimws(as.character(spnf[[1]])) == codigo)
  stopifnot(length(fila) == 1)
  v <- as.numeric(unlist(spnf[fila, col_ini:ncol(spnf)]))
  round(v[match(meses, fechas)], 1)
}

datos <- tibble(
  date                 = meses,
  wti_usd_bbl          = wti$wti_usd_bbl[match(meses, wti$mes)],
  nfps_investment_musd = serie("221"),
  nfps_balance_musd    = serie("3"),
  nfps_revenue_musd    = serie("1"),
  nfps_oil_revenue_musd = serie("11"),
  nfps_fuel_imports_musd = serie("232")
)

stopifnot(nrow(datos) == 131, !anyNA(datos))
write_csv(datos, "../data/analysis/ecuador_oil_fiscal_monthly_2015_2025.csv")
cat("Written", nrow(datos), "months,", format(min(datos$date)), "to",
    format(max(datos$date)), "\n")

# ---- Quarterly and annual columns of the same table -----------------------
# The block before "Mensual" holds the annual columns ("2015", "2023 (p)") and
# the quarterly ones ("I-2015", "IV-2025 (p)"). Both cover the whole of 2025;
# the monthly sample above ends in November.
col_prev <- seq_len(col_ini - 1)
col_prev <- col_prev[col_prev > 2]
et_prev  <- trimws(as.character(unlist(spnf[fila_bloque + 1, col_prev])))

fila_col <- function(codigo, cols) {
  fila <- which(trimws(as.character(spnf[[1]])) == codigo)
  stopifnot(length(fila) == 1)
  round(as.numeric(unlist(spnf[fila, cols])), 1)
}

anios   <- 2015:2025
col_an  <- col_prev[match(as.character(anios), substr(et_prev, 1, 4))]
trimest <- paste0(rep(anios, each = 4), "Q", 1:4)
romanos <- c("I", "II", "III", "IV")
et_trim <- paste0(rep(romanos, length(anios)), "-", rep(anios, each = 4))
col_tr  <- col_prev[match(et_trim, sub(" .*$|\\(.*$", "", et_prev))]
stopifnot(!anyNA(col_an), !anyNA(col_tr))

# ---- Net cost of imported fuels --------------------------------------------
# The bulletins publish figures accumulated from January; the quarterly value is
# the difference between consecutive cumulative figures. Positive values mean
# that the import cost exceeds domestic sales.
acum <- read_csv("../data/raw/bce_fuel_trade_cumulative.csv", show_col_types = FALSE) |>
  mutate(period = factor(period, levels = c("Q1", "H1", "9M", "12M"))) |>
  arrange(year, period)
stopifnot(nrow(acum) == 44, all(acum$year == rep(anios, each = 4)),
          max(abs(acum$sales_kusd - acum$cost_kusd - acum$difference_kusd)) <= 2)
neto <- acum |>
  group_by(year) |>
  mutate(q_kusd = -(difference_kusd - lag(difference_kusd, default = 0))) |>
  ungroup()

# The WTI file ends in November 2025, so the last quarter and the last year
# average the months available.
wti_trim <- wti |>
  filter(mes >= inicio, mes <= fin) |>
  group_by(trimestre = paste0(format(mes, "%Y"), "Q",
                              (as.integer(format(mes, "%m")) + 2) %/% 3)) |>
  summarise(wti = mean(wti_usd_bbl), n = n(), .groups = "drop") |>
  arrange(trimestre)
stopifnot(identical(wti_trim$trimestre, trimest), all(wti_trim$n[-44] == 3),
          wti_trim$n[44] == 2)
wti_anual <- wti |>
  filter(mes >= inicio, mes <= fin) |>
  group_by(y = format(mes, "%Y")) |>
  summarise(wti = mean(wti_usd_bbl), .groups = "drop")

trimestral <- tibble(
  quarter               = trimest,
  wti_usd_bbl           = round(wti_trim$wti, 2),
  nfps_oil_revenue_musd = fila_col("11", col_tr),
  fuel_net_cost_musd    = round(neto$q_kusd / 1000, 1)
)
stopifnot(nrow(trimestral) == 44, !anyNA(trimestral))
write_csv(trimestral, "../data/analysis/ecuador_fuel_net_cost_quarterly_2015_2025.csv")

anual <- tibble(
  year                       = anios,
  wti_usd_bbl                = round(wti_anual$wti, 2),
  nfps_oil_revenue_musd      = fila_col("11", col_an),
  nfps_nonoil_revenue_musd   = fila_col("12", col_an),
  nfps_permanent_exp_musd    = fila_col("21", col_an),
  nfps_investment_musd       = fila_col("221", col_an),
  nfps_nonperm_exp_musd      = fila_col("22", col_an),
  nfps_fuel_imports_musd     = fila_col("232", col_an),
  fuel_net_cost_musd         = round(-acum$difference_kusd[acum$period == "12M"] / 1000, 1)
)
stopifnot(nrow(anual) == 11, !anyNA(anual),
          max(abs(tapply(trimestral$nfps_oil_revenue_musd, rep(anios, each = 4), sum) -
                  anual$nfps_oil_revenue_musd)) < 1,
          max(abs(tapply(trimestral$fuel_net_cost_musd, rep(anios, each = 4), sum) -
                  anual$fuel_net_cost_musd)) < 1)
write_csv(anual, "../data/analysis/ecuador_nfps_annual_2015_2025.csv")

# ---- Monthly net cost of imported fuels ------------------------------------
# Kept apart from the main monthly dataset because it ends in January 2025. The
# monthly and cumulative bulletins differ only by later revisions, which the
# check below bounds at USD 60 million in any year.
mensual <- read_csv("../data/raw/bce_fuel_trade_monthly.csv", show_col_types = FALSE) |>
  transmute(date = as.Date(sprintf("%d-%02d-01", year, month)),
            fuel_net_cost_musd = round((cost_kusd - sales_kusd) / 1000, 1))
suma_anual <- tapply(mensual$fuel_net_cost_musd,
                     format(mensual$date, "%Y"), sum)[as.character(2015:2024)]
stopifnot(nrow(mensual) == 121, !anyNA(mensual),
          identical(mensual$date, seq(inicio, as.Date("2025-01-01"), by = "month")),
          max(abs(suma_anual - anual$fuel_net_cost_musd[anual$year <= 2024])) < 60)
write_csv(mensual, "../data/analysis/ecuador_fuel_net_cost_monthly_2015_2025.csv")
cat("Written", nrow(trimestral), "quarters,", nrow(anual), "years and",
    nrow(mensual), "months of net fuel cost\n")

# ---- Official annual measures ----------------------------------------------
# Kept apart from the annual NFPS file because they cover the General State
# Budget (PGE), not the NFPS, and the split of the investment plan by source
# starts in 2019: earlier reports include credit in source 001. The checks catch
# transcription errors: each table has to add up, and the BCE's total for
# 2010-2023 is USD 53,922 million.
subsidio <- read_csv("../data/raw/bce_fuel_subsidy_annual.csv", show_col_types = FALSE)
regla    <- read_csv("../data/raw/mef_fiscal_rule_annual.csv", show_col_types = FALSE)
plan     <- read_csv("../data/raw/mef_investment_plan_by_source.csv", show_col_types = FALSE)

plan_tot <- plan |>
  filter(group != "total") |>
  group_by(year) |>
  summarise(suma_musd      = sum(accrued_musd),
            plan_debt_musd = round(sum(accrued_musd[group %in% c("external_debt", "domestic_debt")]), 2),
            plan_fiscal_own_musd = round(sum(accrued_musd[group == "fiscal_own"]), 2),
            .groups = "drop") |>
  mutate(plan_total_musd = plan$accrued_musd[plan$group == "total"])

stopifnot(
  identical(as.numeric(subsidio$year), as.numeric(2010:2025)),
  abs(sum(subsidio$total_musd[subsidio$year <= 2023]) - 53922) <= 5,
  max(abs(subsidio$gasoline_musd + subsidio$other_fuels_musd - subsidio$total_musd)) <= 1,
  identical(as.numeric(regla$year), as.numeric(anios)),
  with(regla, max(abs(permanent_revenue_musd - permanent_expenditure_musd -
                      permanent_balance_musd))) < 0.02,
  with(regla, max(abs(nonpermanent_revenue_musd - nonpermanent_expenditure_musd -
                      nonpermanent_balance_musd))) < 0.02,
  with(regla, max(abs(permanent_balance_musd + nonpermanent_balance_musd -
                      overall_balance_musd))) < 0.02,
  identical(as.numeric(plan_tot$year), as.numeric(2019:2025)),
  max(abs(plan_tot$plan_total_musd - plan_tot$suma_musd)) < 0.03)

# The table includes the fuel-import account (CFDD) from 2016 to 2022. Taking out
# its revenue and expenditure gives the balance without it.
con_cfdd <- regla$cfdd_in_table == "yes"
oficial <- regla |>
  transmute(year,
            fuel_subsidy_musd = subsidio$total_musd[match(year, subsidio$year)],
            permanent_revenue_musd, permanent_expenditure_musd, permanent_balance_musd,
            permanent_balance_ex_cfdd_musd = round(permanent_balance_musd -
              ifelse(con_cfdd, cfdd_revenue_musd - cfdd_expenditure_musd, 0), 2),
            nonpermanent_revenue_musd, nonpermanent_expenditure_musd,
            nonpermanent_balance_musd) |>
  left_join(select(plan_tot, year, plan_total_musd, plan_debt_musd, plan_fiscal_own_musd),
            by = "year")
stopifnot(nrow(oficial) == 11, !anyNA(select(oficial, -starts_with("plan_"))),
          sum(!is.na(oficial$plan_total_musd)) == 7,
          oficial$permanent_balance_ex_cfdd_musd[oficial$year == 2019] == -588.29)
write_csv(oficial, "../data/analysis/ecuador_official_annual_2015_2025.csv")
cat("Written", nrow(oficial), "years of official budget measures\n")
