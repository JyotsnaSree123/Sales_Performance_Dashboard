# Sales Performance Analysis Dashboard

Analysis of 6 months of sales data (Jan–Jun 2026) using **SQL, Python/Excel-style cleaning, and Power BI** to identify revenue trends, customer purchasing patterns, and regional/category performance — supporting business decisions aimed at performance improvement.

## Project Overview

This project simulates an end-to-end sales analytics workflow:
1. **Raw data ingestion** — messy exported sales data with real-world data quality issues (duplicates, inconsistent region names, mixed date formats, currency symbols in text fields)
2. **Data cleaning & transformation** — SQL scripts to standardize, dedupe, and type-cast the dataset into an analysis-ready table
3. **Analysis** — SQL queries covering revenue trends, customer purchasing patterns, and regional/category profitability
4. **Visualization** — a Power BI-ready data model with documented DAX measures, plus a lightweight interactive HTML dashboard for quick viewing

## Tech Stack
- **SQL** (MySQL syntax) — data cleaning, aggregation, window functions
- **Python (pandas)** — used to generate/clean the sample dataset for this repo
- **Power BI** — data model, DAX measures, dashboard design (documented in `/powerbi`)
- **HTML/Chart.js** — interactive dashboard preview (`/dashboard/index.html`)

## Repository Structure
```
sales-performance-dashboard/
├── README.md
├── data/
│   ├── sales_data_raw.csv       # raw, messy export (426 rows)
│   └── sales_data_clean.csv     # cleaned, analysis-ready (412 rows)
├── sql/
│   ├── 01_create_table.sql
│   ├── 02_data_cleaning.sql
│   ├── 03_revenue_analysis.sql
│   ├── 04_customer_patterns.sql
│   └── 05_regional_profit_analysis.sql
├── powerbi/
│   └── DAX_measures.md          # data model + DAX measures + layout guide
└── dashboard/
    ├── index.html                # interactive HTML dashboard (open directly in browser)
    └── data.json
```

## Data Cleaning Summary
| Issue | Rows Affected | Fix Applied |
|---|---|---|
| Exact duplicate rows | 6 | Removed |
| Missing Customer ID | 8 | Flagged and removed |
| Inconsistent region casing/abbreviations | ~50% of rows | Standardized to Title Case, "Hyd" → "Hyderabad" |
| Mixed date formats (`dd-mm-yyyy`, `dd/mm/yy`, `Month dd, yyyy`) | All rows | Parsed into a single `DATE` type |
| Currency as text (₹, commas, brackets for negatives) | All rows | Cast to `DECIMAL(10,2)` |

**Result:** 426 raw rows → 412 clean, analysis-ready rows.

## Key Insights

- **Total Revenue:** ₹10,20,888 across 412 orders — **Avg Order Value:** ₹2,478
- **Total Profit:** ₹2,79,123 — **Overall Profit Margin:** 27.3%
- **Top-performing category:** Apparel (₹2,59,836 revenue), followed closely by Electronics (₹2,48,725)
- **Top region by revenue:** Hyderabad (₹2,43,583), but Bangalore has a comparably strong profit margin
- **Revenue peaked in May 2026** (₹2,23,964), a ~30% jump over the prior month — worth investigating for a repeatable driver (promotion, seasonality)
- **Best-selling product:** Mixer Grinder (₹1,10,963 revenue) — the single highest revenue-generating SKU
- Regional analysis flags **Chennai and Mumbai** as lower-revenue regions relative to Hyderabad/Pune — candidates for a targeted regional push

## How to Reproduce

1. **Load the data:** create the MySQL database and table using `sql/01_create_table.sql`, then import `data/sales_data_raw.csv`.
2. **Clean it:** run `sql/02_data_cleaning.sql` to produce the `sales_clean` table.
3. **Analyze:** run `sql/03_revenue_analysis.sql`, `04_customer_patterns.sql`, and `05_regional_profit_analysis.sql` for the full insight set.
4. **Visualize in Power BI:** import `data/sales_data_clean.csv`, and follow `powerbi/DAX_measures.md` to build the data model, DAX measures, and dashboard layout.
5. **Quick preview:** open `dashboard/index.html` directly in any browser — no server required, all data is embedded.

## Author
**Jyotsna Sree**
[LinkedIn](https://www.linkedin.com/in/jyotsna-sree-260b85276/)
