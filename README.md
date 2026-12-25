# Logistics Reconciliation & Analytics Dashboard

**An end-to-end logistics analytics project focused on financial reconciliation, revenue analysis, operating costs, and business intelligence visualization using Python, Power BI, and Google Looker Studio.**

## Project Overview

This project focuses on analyzing logistics financial and operational data to understand revenue performance, operating expenses, profitability, and cost variations across monthly periods.

Python and Pandas were used for data processing, analysis, and CSV generation. The processed dataset was then used to develop interactive visualizations and dashboards in Microsoft Power BI and Google Looker Studio.

The analysis covers **20 months (January 2018 – August 2019)** and approximately **$5.46 million in net revenue**.

## Project Objectives

- Analyze monthly revenue and operating costs.
- Evaluate profitability and profit margin trends.
- Examine transportation costs and cost per kilometer.
- Identify financial discrepancies and unusual cost variations.
- Compare monthly and year-over-year performance.
- Transform processed data into meaningful business insights.
- Explore dashboard development using different BI platforms.

## Technology Stack

| Technology           | Purpose                              |
| -------------------- | ------------------------------------ |
| Python               | Data processing and analysis         |
| Pandas               | Data manipulation and transformation |
| CSV                  | Prepared analytical dataset          |
| Microsoft Power BI   | Interactive dashboard development    |
| Google Looker Studio | Data visualization and reporting     |
| MySQL                | Supplementary SQL practice           |

## Project Workflow

### 1. Python – Data Processing & Analysis

Used Python and Pandas to process and analyze the logistics dataset.

Key activities:

- Data manipulation and preparation.
- Handling and processing analytical data.
- Monthly aggregation and financial calculations.
- Revenue and operating cost analysis.
- Calculation and validation of analytical metrics.
- Exporting processed data into CSV format.

### 2. CSV – Dataset Generation

Generated a structured monthly reconciliation dataset using Python.

The CSV file served as the primary data source for the business intelligence dashboards.

### 3. Microsoft Power BI – Dashboard Development

Imported the processed CSV dataset into Power BI to develop an interactive logistics reconciliation dashboard.

**Key metrics and visualizations:**

- Net Revenue
- Total Operating Cost
- Profit Margin
- Cost per Kilometer
- Cost Drift
- Monthly Financial Trends
- Year-over-Year Comparisons
- Negative Margin Indicators

### 4. Google Looker Studio – Data Visualization
<img width="800" height="599" alt="image" src="https://github.com/user-attachments/assets/ea0a35be-7e12-45e7-8bb2-f508255a925f" />

Used Google Looker Studio (formerly Google Data Studio) to create additional visual reports using the processed logistics data.

Key activities:

- Connected the prepared dataset.
- Developed financial and operational visualizations.
- Explored interactive reporting capabilities.
- Presented analytical metrics through an alternative BI platform.

### 5. MySQL – Supplementary SQL Work

Included SQL scripts demonstrating database querying and analytical operations as supplementary project material.

## Key Metrics & Business Logic

| Metric               | Description                                                         |
| -------------------- | ------------------------------------------------------------------- |
| Net Revenue          | Monthly net revenue                                                 |
| Total Operating Cost | Total monthly operating expenses                                    |
| Margin               | Net Revenue − Total Operating Cost                                  |
| Cost per KM          | Total Operating Cost / Kilometers Travelled                         |
| Cost Drift           | Difference between total operating costs and listed cost components |
| Negative Margin Flag | Identifies periods with negative margins                            |

## Key Findings

- Analyzed approximately **$5.46 million in net revenue** across 20 months.
- Examined monthly financial performance and cost trends.
- Developed cost-per-kilometer metrics to assess transportation efficiency.
- Used cost drift indicators to identify differences between total operating costs and their listed components.
- Included negative-margin indicators to highlight potentially unprofitable periods.
- Explored different approaches to presenting business insights through Power BI and Looker Studio.

## Repository Structure

```text
logistics-reconciliation-dashboard/
│
├── logistics-reconciliation-dashboard.pbix
│   └── Power BI dashboard
│
├── logistics_analysis.ipynb
│   └── Python data processing and analysis
│
├── logistics_cleaning.sql
│   └── Supplementary SQL queries
│
├── monthly_recon.csv
│   └── Processed monthly reconciliation dataset
│
├── Logistics_Reconciliation_Dashboard.pdf
│   └── Dashboard documentation
│
└── README.md
    └── Project documentation
```

## How to Explore the Project

1. Clone or download this repository.
2. Open `logistics_analysis.ipynb` using Jupyter Notebook.
3. Review the generated `monthly_recon.csv` dataset.
4. Open the `.pbix` file using Microsoft Power BI Desktop.
5. Explore the Google Looker Studio report using its published report link, if available.
6. Review the SQL script for supplementary SQL practice.

## Project Outcome

This project demonstrates a practical data analytics workflow involving Python-based data processing, structured dataset generation, and business intelligence visualization.

By exploring both Microsoft Power BI and Google Looker Studio, the project also demonstrates familiarity with different reporting and dashboard development platforms.

The primary objective was to transform raw logistics data into structured analytical information and communicate meaningful financial and operational insights.

## Author

**Nathan Chakrawarthi**

M.Sc. Mathematics | Aspiring Data Analyst,Data Scientist

- GitHub: [nathanchakrawarthi](https://github.com/nathanchakrawarthi)
