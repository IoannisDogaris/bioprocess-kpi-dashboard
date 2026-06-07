# Bioprocess KPI Dashboard  
*A modular Shiny application for monitoring synthetic bioprocess performance across three cultivation scales (1 L, 100 L, 1000 L).*

---

## Overview

This project is a fully modular, end‑to‑end Shiny dashboard for calculating and visualizing key performance indicators (KPIs) across three synthetic bioprocess scales:

- **1 L** (bench scale)  
- **100 L** (pilot scale)  
- **1000 L** (production scale)

The application demonstrates a realistic bioprocess analytics workflow while using **synthetic data** and **abstracted scale‑specific logic** to avoid any proprietary or confidential information.

The repo includes:

- A clean, modern Shiny app (`app.R`)  
- Modular R scripts for loading, cleaning, and analyzing data  
- Synthetic Excel log generators for each scale  
- Example KPI outputs (based on synthetic data)  
- A reproducible folder structure suitable for real‑world analytics teams  

---

## Features

### ✔ Modular architecture
All logic is split into reusable modules:

- `data_loading.R`  
- `data_cleaning.R`  
- `kpi_calculation.R`  
- `plotting.R`  
- `generate_synthetic_data.R`  
- `utils.R`

Each module contains **scale‑specific sub‑functions**, mirroring real industrial complexity.

### ✔ Synthetic data generation
The project includes functions to generate realistic‑looking synthetic logs for each scale:

- different sampling frequencies  
- different variable sets  
- different ranges and noise patterns  
- intentional missing values and quirks  

### ✔ KPI calculation
Each scale has its own KPI logic, implemented cleanly inside:

- `kpi_1L()`  
- `kpi_100L()`  
- `kpi_1000L()`

KPIs include:

- biomass trends  
- record counts and active batch IDs
- yield metrics  

### ✔ Interactive Shiny dashboard
The app provides:

- scale selection  
- date‑range filtering  
- KPI tables  
- time‑series plots  
- automatic data refresh  

---

## Repository Structure

```text
bioprocess-kpi-dashboard/
├─ app.R
├─ R/
│  ├─ data_loading.R
│  ├─ data_cleaning.R
│  ├─ kpi_calculation.R
│  ├─ plotting.R
│  ├─ generate_synthetic_data.R
│  └─ utils.R
├─ data/
│  ├─ raw_example/
│  │   ├─ 1L_log_example.xlsx
│  │   ├─ 100L_log_example.xlsx
│  │   └─ 1000L_log_example.xlsx
│  └─ processed_example/
├─ www/
│  └─ logo.jpg
├─ README.md
└─ .gitignore
```

---

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/<your-username>/bioprocess-kpi-dashboard.git
cd bioprocess-kpi-dashboard
```

### 2. Install required R packages

```r
install.packages(c(
  "shiny", "tidyverse", "readxl", "writexl",
  "lubridate", "janitor", "ggplot2"
))
```

---

## Generating Synthetic Data

Before running the app, generate example logs:

```r
source("R/generate_synthetic_data.R")
generate_all_synthetic()
```

This populates:

```
data/raw_example/
```

with synthetic Excel logs for each scale.

---

## Running the App

```r
shiny::runApp()
```

The dashboard will open in your browser.

---

## How the Pipeline Works

### 1. Load
`load_logs(scale)`  
Reads the appropriate synthetic Excel file and applies scale‑specific parsing.

### 2. Clean
`clean_data_by_scale(df, scale)`  
Applies harmonization, timestamp handling, missing‑value logic, and scale‑specific rules.

### 3. Calculate KPIs
`calculate_kpis(df, scale)`  
Computes scale‑specific KPIs using modular functions.

### 4. Visualize
`plot_timeseries(df, scale, date_range)`  
Generates time‑series plots for biomass, yield, or other variables.

---

## Why This Project Exists

This dashboard demonstrates a realistic bioprocess analytics workflow using fully synthetic data.  
It highlights:

- data engineering and preprocessing  
- reproducible, modular R pipelines  
- Shiny app development  
- KPI definition and calculation  
- scale‑specific data handling  
- synthetic data generation  
- clean, maintainable repo architecture  

The project is designed as a standalone example of how to structure and deliver a bioprocess analytics tool in a modern, transparent, and reproducible way.

---

## Project Status

This repository contains a working prototype of a bioprocess KPI dashboard using synthetic data.  
Core modules, the Shiny UI, and the synthetic data generator are functional.  
Date‑range filtering affects both the trends and the KPI calculations, but batch counts may not always change because the synthetic data uses simplified batch IDs.

This prototype is intended to demonstrate structure, modularity, and workflow — not realistic batch behavior. Future versions will refine batch logic and add more detailed KPIs.

---

## Future Improvements

- Add batch‑level drill‑downs  
- Add multi‑variable trend overlays  
- Add anomaly detection  
- Add automated monthly KPI exports  
- Add unit tests for each module  
- Add CI/CD with GitHub Actions  

---

## License

MIT License.