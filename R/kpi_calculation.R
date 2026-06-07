library(dplyr)

calculate_kpis <- function(df, scale = c("1L", "100L", "1000L")) {
  scale <- match.arg(scale)
  df <- as_tibble(df)

  # Coerce numeric columns defensively
  df <- df %>%
    mutate(
      biomass = as.numeric(biomass),
      product_yield = as.numeric(product_yield),
      temperature = if ("temperature" %in% names(.)) as.numeric(temperature) else NA_real_,
      ph = if ("ph" %in% names(.)) as.numeric(ph) else NA_real_
    )

  # Debug message (visible in console)
  message("calculate_kpis: input rows = ", nrow(df), " | scale = ", scale)

  out <- switch(
    scale,
    "1L"    = kpi_1L(df),
    "100L"  = kpi_100L(df),
    "1000L" = kpi_1000L(df)
  )

  out %>% mutate(scale = scale) %>% select(scale, everything())
}

kpi_1L <- function(df) {
  df %>%
    summarise(
      n_records      = n(),
      n_active      = n_distinct(batch_id),
      mean_biomass   = mean(biomass, na.rm = TRUE),
      mean_product_y = mean(product_yield, na.rm = TRUE)
    )
}

# For now keep 100L and 1000L consistent; add scale-specific KPIs later
kpi_100L <- kpi_1L
kpi_1000L <- kpi_1L
