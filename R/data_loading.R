library(janitor)
library(readxl)
library(dplyr)

# load_logs: main entry point
load_logs <- function(scale = c("1L", "100L", "1000L")) {
  scale <- match.arg(scale)
  switch(
    scale,
    "1L"    = load_1L_logs(),
    "100L"  = load_100L_logs(),
    "1000L" = load_1000L_logs()
  )
}

load_1L_logs <- function() {
  path <- file.path("data", "raw_example", "1L_log_example.xlsx")
  readxl::read_excel(path, sheet = 1) |>
    janitor::clean_names()
}

load_100L_logs <- function() {
  path <- file.path("data", "raw_example", "100L_log_example.xlsx")
  readxl::read_excel(path, sheet = 1) |>
    janitor::clean_names()
}

load_1000L_logs <- function() {
  path <- file.path("data", "raw_example", "1000L_log_example.xlsx")
  readxl::read_excel(path, sheet = 1) |>
    janitor::clean_names()
}
