library(ggplot2)
library(dplyr)

plot_timeseries <- function(df, scale, date_range) {
  df |>
    filter(timestamp >= date_range[1], timestamp <= date_range[2]) |>
    ggplot(aes(x = timestamp, y = biomass)) +
    geom_line(color = "steelblue") +
    labs(
      title = paste("Biomass over time -", scale),
      x = "Time",
      y = "Biomass"
    ) +
    theme_minimal()
}
