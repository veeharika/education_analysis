# memphis_school_analysis.R
# This script analyzes mock educational data for Memphis-area schools,
# demonstrating skills in data cleaning, longitudinal analysis, and visualization.

# Load necessary R packages.
# Run install.packages("dplyr") and install.packages("ggplot2") if you don't have them.
library(dplyr)
library(ggplot2)
library(readr) # For reading CSV files
library(tidyr) # For data manipulation

# --- Data Ingestion ---
# Load the mock dataset from the CSV file.
tryCatch(
  {
    raw_data <- read_csv("memphis_schools_data.csv", show_col_types = FALSE)
    print("Data loaded successfully.")
  },
  error = function(e) {
    stop("Error: Could not load 'memphis_schools_data.csv'. Please ensure the file is in the same directory.")
  }
)

# --- Data Cleaning & Preparation ---
# Standardize column names, fill missing values, and clean inconsistent data.
data_clean <- raw_data %>%
  # Use janitor::clean_names() for a more robust solution on real data.
  # For this mock data, we will manually standardize.
  rename(GradRate = GraduationRate) %>%
  
  # Fill missing 'GradRate' values with the 'four_year_grad_rate' column.
  mutate(GradRate = coalesce(GradRate, four_year_grad_rate)) %>%
  
  # Ensure SchoolName is consistent by converting to uppercase.
  mutate(SchoolName = toupper(SchoolName),
         Year = as.integer(Year)) %>%
  
  # Filter out rows with missing key information.
  filter(!is.na(GradRate)) %>%
  
  # Clean up inconsistent demographic labels.
  mutate(
    DemographicGroup = case_when(
      DemographicGroup == "Black/African American" ~ "Black",
      DemographicGroup == "Hispanic/Latino" ~ "Hispanic",
      TRUE ~ DemographicGroup
    )
  )

# --- Data Analysis: Longitudinal and Demographic Breakdowns ---
# Calculate the average graduation rate for each demographic group over time.
demographics_summary <- data_clean %>%
  group_by(Year, DemographicGroup) %>%
  summarise(
    AvgGradRate = mean(GradRate, na.rm = TRUE),
    TotalEnrollment = sum(Enrollment, na.rm = TRUE),
    .groups = "drop" # Drop grouping to avoid issues in later steps
  )

# Calculate the year-over-year percentage change.
longitudinal_analysis <- demographics_summary %>%
  group_by(DemographicGroup) %>%
  arrange(Year) %>%
  mutate(
    YoY_Change = (AvgGradRate - lag(AvgGradRate)) / lag(AvgGradRate) * 100
  ) %>%
  ungroup()

# --- Data Visualization ---
# Create a compelling time series plot using ggplot2.
grad_plot <- ggplot(demographics_summary, aes(x = Year, y = AvgGradRate, color = DemographicGroup, group = DemographicGroup)) +
  geom_line(size = 1.2) +
  geom_point(size = 3, shape = 21, fill = "white", stroke = 1.5) +
  labs(
    title = "Graduation Rate Trends by Demographic Group in Memphis Schools",
    subtitle = "Analysis of mock longitudinal data from 2022-2024",
    x = "Year",
    y = "Average Graduation Rate (%)",
    color = "Demographic Group"
  ) +
  scale_y_continuous(limits = c(70, 100), breaks = seq(70, 100, 5)) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(face = "bold", size = 18, hjust = 0.5),
    plot.subtitle = element_text(hjust = 0.5),
    legend.position = "bottom"
  )

# Save the plot as a PNG file.
ggsave("graduation_trends_plot.png", grad_plot, width = 10, height = 6)

print("Analysis complete. Check your directory for 'graduation_trends_plot.png'.")