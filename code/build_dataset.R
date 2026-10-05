# Builds data/analysis/ecuador_oil_fiscal_monthly_2015_2025.csv from the raw
# source files in data/raw/. Run from the code/ directory:
#
#   Rscript build_dataset.R
#
# Sources
#   data/raw/MCOILWTICO.csv       WTI spot price, monthly average, USD per
#                                 barrel (U.S. EIA via FRED, series MCOILWTICO).
#   data/raw/OperSPNF_DOLARES.xlsx Operations of the Non-Financial Public
#                                 Sector, accrual basis, millions of USD
#                                 (Banco Central del Ecuador).
#
# The WTI series is used as published: EIA's own monthly average of trading-day
# spot prices. The fiscal series are read by their BCE
# transaction code, not by row position: 1 = total revenue, 221 = investment
# in non-financial assets, 3 = overall balance (Resultado Global). They are
# rounded to one decimal, the precision at which the BCE bulletin reports them.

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
  nfps_revenue_musd    = serie("1")
)

stopifnot(nrow(datos) == 131, !anyNA(datos))
write_csv(datos, "../data/analysis/ecuador_oil_fiscal_monthly_2015_2025.csv")
cat("Written", nrow(datos), "months,", format(min(datos$date)), "to",
    format(max(datos$date)), "\n")
