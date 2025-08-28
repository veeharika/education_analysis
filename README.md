# Memphis School Graduation Trends Analysis

This project demonstrates my ability to clean, analyze, and visualize educational data, reflecting the skills outlined for the Research Assistant role at Memphis Education Fund (MEF). It uses **mock data from Memphis-area schools** to showcase methods that can be directly applied to real datasets (e.g., TCAP, Ready Graduate, ACT scores).

## Overview

The script (`memphis_school_analysis.R`) performs the following steps:

### 1. Data Ingestion
- Reads a mock CSV dataset (`memphis_schools_data.csv`) with school-level graduation rates, enrollment, demographic groups, and academic years.

### 2. Data Cleaning
- Standardizes column names and fills missing values.
- Normalizes school and demographic labels (e.g., merges "Black/African American" into "Black").
- Filters out rows with missing or inconsistent data.

### 3. Longitudinal Analysis
- Aggregates graduation rates by year and demographic group.
- Calculates year-over-year (YoY) changes to observe performance shifts over time.

### 4. Visualization
- Generates a time series line chart of graduation rate trends by demographic group (2022–2024).
- Saves the plot as `graduation_trends_plot.png`.

## Output

- **Visualization:** A publication-ready PNG file for reports and presentations.
- **Cleaned Dataset:** Prepared in memory (can be exported as CSV if needed).

## Tools & Libraries

- **R Programming**: Analysis and visualization.
- Libraries: `dplyr`, `ggplot2`, `readr`, `tidyr`.

## Alignment with MEF Role

This project illustrates:
- Data cleaning and integration across sources.
- Longitudinal trend analysis of key school performance indicators.
- Equity-focused breakdown by demographic groups.
- Visualization for stakeholder communication.

## How to Run

1. Place `memphis_schools_data.csv` in the same directory as the script.
2. Install required packages:
   ```r
   install.packages(c("dplyr", "ggplot2", "readr", "tidyr"))
3. Run the script:
  source("memphis_school_analysis.R")
4. Check for:
graduation_trends_plot.png in the working directory.