library(writexl)
library(dplyr)

generate_all_synthetic <- function() {
  dir.create("data/raw_example", showWarnings = FALSE, recursive = TRUE)

  synthesize_1L()
  synthesize_100L()
  synthesize_1000L()
}

# -------------------------
# 1L scale (bench scale)
# -------------------------
synthesize_1L <- function() {
  set.seed(1)
  n <- 200
  df <- tibble(
    timestamp      = seq.POSIXt(
      from = as.POSIXct(Sys.Date() - 200),
      by   = "1 day",
      length.out = n
    ),
    batch_id       = sample(paste0("1L_", 1:10), n, replace = TRUE),
    biomass        = pmax(rnorm(n, 3, 0.5), 0),
    product_yield  = pmax(rnorm(n, 0.8, 0.1), 0),
    temperature    = rnorm(n, 25, 1),
    ph             = rnorm(n, 7, 0.2)
  )
  writexl::write_xlsx(df, "data/raw_example/1L_log_example.xlsx")
}

# -------------------------
# 100L scale (pilot scale)
# -------------------------
synthesize_100L <- function() {
  set.seed(2)
  n <- 300
  df <- tibble(
    timestamp      = seq.POSIXt(
      from = as.POSIXct(Sys.Date() - 150),
      by   = "12 hours",
      length.out = n
    ),
    batch_id       = sample(paste0("100L_", 1:8), n, replace = TRUE),
    biomass        = pmax(rnorm(n, 15, 2), 0),
    product_yield  = pmax(rnorm(n, 0.75, 0.08), 0),
    temperature    = rnorm(n, 27, 0.8),
    ph             = rnorm(n, 6.9, 0.15),
    dissolved_o2   = pmax(rnorm(n, 60, 10), 0)
  )
  writexl::write_xlsx(df, "data/raw_example/100L_log_example.xlsx")
}

# -------------------------
# 1000L scale (production scale)
# -------------------------
synthesize_1000L <- function() {
  set.seed(3)
  n <- 500
  df <- tibble(
    timestamp      = seq.POSIXt(
      from = as.POSIXct(Sys.Date() - 125),
      by   = "6 hours",
      length.out = n
    ),
    batch_id       = sample(paste0("1000L_", 1:5), n, replace = TRUE),
    biomass        = pmax(rnorm(n, 40, 5), 0),
    product_yield  = pmax(rnorm(n, 0.70, 0.05), 0),
    temperature    = rnorm(n, 28, 0.5),
    ph             = rnorm(n, 6.8, 0.1),
    dissolved_o2   = pmax(rnorm(n, 55, 8), 0),
    airflow_rate   = pmax(rnorm(n, 120, 20), 0)
  )
  writexl::write_xlsx(df, "data/raw_example/1000L_log_example.xlsx")
}

generate_all_synthetic()
