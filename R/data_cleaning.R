library(dplyr)
library(lubridate)

clean_data_by_scale <- function(df, scale = c("1L", "100L", "1000L")) {
  scale <- match.arg(scale)
  switch(
    scale,
    "1L"    = clean_1L(df),
    "100L"  = clean_100L(df),
    "1000L" = clean_1000L(df)
  )
}

clean_1L <- function(df) {
  df |>
    mutate(
      timestamp = as.POSIXct(timestamp),
      across(where(is.character), ~na_if(.x, "")),
      # add your 1L cleaning rules here
    )
}

clean_100L <- function(df) {
  df |>
    mutate(
      timestamp = as.POSIXct(timestamp),
      # add your 100L cleaning rules here
    )
}

clean_1000L <- function(df) {
  df |>
    mutate(
      timestamp = as.POSIXct(timestamp),
      # add your 1000L cleaning rules here
    )
}
