library(dplyr)

calculate_kpis <- function(df, scale = c("1L", "100L", "1000L")) {
  scale <- match.arg(scale)
  switch(
    scale,
    "1L"    = kpi_1L(df),
    "100L"  = kpi_100L(df),
    "1000L" = kpi_1000L(df)
  )
}

kpi_1L <- function(df) {
  df |>
    summarise(
      n_batches      = n_distinct(batch_id),
      mean_biomass   = mean(biomass, na.rm = TRUE),
      mean_product_y = mean(product_yield, na.rm = TRUE)
    )
}

kpi_100L <- function(df) {
  df |>
    summarise(
      n_batches      = n_distinct(batch_id),
      mean_biomass   = mean(biomass, na.rm = TRUE),
      mean_product_y = mean(product_yield, na.rm = TRUE)
    )
}

kpi_1000L <- function(df) {
  df |>
    summarise(
      n_batches      = n_distinct(batch_id),
      mean_biomass   = mean(biomass, na.rm = TRUE),
      mean_product_y = mean(product_yield, na.rm = TRUE)
    )
}
