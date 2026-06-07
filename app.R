library(shiny)
library(tidyverse)

source("R/data_loading.R")
source("R/data_cleaning.R")
source("R/kpi_calculation.R")
source("R/plotting.R")

ui <- fluidPage(
  tags$img(src = "logo.jpg", height = "80px", style = "margin-bottom: 10px;"),
  titlePanel("Bioprocess KPI Dashboard"),
  sidebarLayout(
    sidebarPanel(
      selectInput(
        "scale",
        "Cultivation scale:",
        choices = c("1L", "100L", "1000L"),
        selected = "1L"
      ),
      dateRangeInput(
        "date_range",
        "Date range:",
        start = Sys.Date() - 180,
        end   = Sys.Date()
      ),
      actionButton("refresh", "Refresh data")
    ),
    mainPanel(
      tabsetPanel(
        tabPanel("KPIs", tableOutput("kpi_table")),
        tabPanel("Trends", plotOutput("trend_plot"))
      )
    )
  )
)

server <- function(input, output, session) {

  raw_data <- eventReactive(input$refresh, {
    load_logs(scale = input$scale)
  })

  clean_data <- reactive({
    req(raw_data())
    clean_data_by_scale(raw_data(), scale = input$scale)
  })

  kpi_data <- reactive({
    req(clean_data())
    df <- clean_data()
    # ensure timestamp is Date
    if (!inherits(df$timestamp, "Date")) df <- df %>% mutate(timestamp = as.Date(timestamp))
    dr <- input$date_range
    df_filtered <- df %>% filter(timestamp >= dr[1], timestamp <= dr[2])
    calculate_kpis(df_filtered, scale = input$scale)
  })

  output$kpi_table <- renderTable({
    req(kpi_data())
    kpi_data()
  })

  output$trend_plot <- renderPlot({
    req(clean_data())
    plot_timeseries(clean_data(), scale = input$scale, date_range = input$date_range)
  })
}

shinyApp(ui, server)
