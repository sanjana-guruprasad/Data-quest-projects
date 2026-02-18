# COVID-19 Global Testing Efficiency Analysis

## Project Overview

This project analyzes global COVID-19 data collected between January 20 and June 1, 2020 using the R programming language. The dataset, sourced from Kaggle, contains daily and cumulative records of COVID-19 tests conducted, positive cases, hospitalizations, recoveries, and deaths reported by country.

The goal is to apply a structured data analysis workflow — covering data import, cleaning, filtering, aggregation, and summarization — while using core R data structures including dataframes, vectors, matrices, and lists. The analysis focuses on the ten most-tested countries during this period to evaluate how effectively each country was detecting cases relative to the number of tests it conducted.



## Research Questions

1. Which countries reported the highest number of positive COVID-19 cases relative to the number of tests conducted during the early outbreak (January–June 2020)?
2. What does a high positive-to-test ratio reveal about a country's testing capacity and visibility into its own outbreak?

A high ratio of positive results to total tests is generally interpreted as a sign that a country was under-testing — only catching the most severe cases while missing milder or asymptomatic infections. This project uses that ratio as the primary metric for comparing early pandemic response across countries.



## Methodology and Technical Workflow

The analysis follows a six-step pipeline from raw data to final summary.

**Step 1 - Load and Explore the Data**

The dataset is imported using `read_csv()` from the `readr` package and stored as `covid_df`. Initial exploration uses `dim()` to check dimensions, `colnames()` to review column names, `head()` to preview rows, and `glimpse()` to inspect column types and sample values.

**Step 2 - Filter to Country-Level Records**

The `Province_State` column contains a mix of country-level and state/province-level entries. To prevent double-counting, only rows where `Province_State == "All States"` are kept. The column is then removed as it no longer carries unique information. The result is stored as `covid_df_all_states`.

**Step 3 - Isolate Daily Metrics**

The dataset contains both cumulative and daily columns, which cannot be compared or summed together without introducing bias. The following daily columns are selected and stored as `covid_df_all_states_daily`: `Date`, `Country_Region`, `active`, `hospitalizedCurr`, `daily_tested`, and `daily_positive`.

**Step 4 - Aggregate and Rank the Top 10 Countries**

Daily values are summed by country using `group_by()` and `summarize()` from `dplyr`, then sorted in descending order by total tests conducted. The top 10 countries are extracted and stored as `covid_top_10`.

**Step 5 — Compute Positive-to-Tested Ratios**

Named vectors are created from the `covid_top_10` dataframe for tested cases, positive cases, active cases, and hospitalized cases. The positive-to-tested ratio is calculated by dividing `positive_cases` by `tested_cases`. The top 3 countries by ratio are identified and stored as `positive_tested_top_3`.

**Step 6 — Build a Summary Matrix and Consolidated List**

A matrix (`covid_mat`) is constructed for the top 3 countries using `rbind()`, containing each country's ratio and case totals. All data structures produced throughout the analysis — dataframes, the matrix, vectors, the research question, and the answer — are consolidated into a single nested list called `covid_analysis_list`.



## Key Findings

Among the ten most-tested countries, the United Kingdom, United States, and Turkey recorded the highest positive-to-tested ratios during the analysis period.

| Country | Tests Conducted | Positive Cases | Positive/Tested Ratio |
|---|---|---|---|
| United Kingdom | 1,473,672 | 166,909 | 0.11 |
| United States | 17,282,363 | 1,877,179 | 0.10 |
| Turkey | 2,031,192 | 163,941 | 0.08 |

The United Kingdom's ratio of 0.11 means approximately 1 in every 9 tests returned a positive result. Public health guidelines generally flag a ratio above 0.05 as an indicator of insufficient testing capacity. All three countries exceeded this threshold throughout the early outbreak, suggesting their confirmed case counts represented only a portion of true infections at the time. Despite conducting the highest raw volume of tests globally during this period, the United States still returned a 10% positive rate, reflecting how rapidly transmission outpaced testing infrastructure in the early months of the pandemic.


## Requirements and Setup

**Language:** R (version 4.0 or higher recommended)  
**IDE:** RStudio  
**Report format:** R Markdown

**Required packages:**

```r
install.packages(c("readr", "tibble", "dplyr"))
```

| Package | Use |
|---|---|
| `readr` | Import the CSV dataset |
| `tibble` | Explore data with `glimpse()` |
| `dplyr` | Filter, select, group, and summarize data |

**To run the analysis:**

1. Clone or download this repository
2. Place `covid19.csv` in the project root directory
3. Open `covid19_analysis.Rmd` in RStudio
4. Run `install.packages(c("readr", "tibble", "dplyr"))` if packages are not already installed
5. Click **Knit** to render the full report, or run the code chunks individually
