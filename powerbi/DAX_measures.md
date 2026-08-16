# Power BI — Data Model & DAX Measures

## Data Model
Import `data/sales_data_clean.csv` into Power BI. Use a **star schema**:

- **Fact table:** `Sales` (from `sales_data_clean.csv`)
- **Dimension tables** (optional, built via Power Query "Reference" + Remove Duplicates):
  - `Dim_Product` — ProductCategory, Product
  - `Dim_Region` — Region
  - `Dim_Date` — a standard Date table (Year, Month, Month Name, Quarter) related to `OrderDate`

Relationships: one-to-many from each dimension table to the `Sales` fact table.

## Core DAX Measures

```DAX
Total Sales = SUM(Sales[Sales])

Total Profit = SUM(Sales[Profit])

Profit Margin % = DIVIDE([Total Profit], [Total Sales], 0)

Total Orders = COUNTROWS(Sales)

Average Order Value = DIVIDE([Total Sales], [Total Orders], 0)
```

## Time Intelligence

```DAX
Sales Last Month =
CALCULATE([Total Sales], DATEADD('Dim_Date'[Date], -1, MONTH))

MoM Growth % =
DIVIDE([Total Sales] - [Sales Last Month], [Sales Last Month], 0)
```

## Ranking Measures (for Top N visuals)

```DAX
Product Sales Rank =
RANKX(ALL(Sales[Product]), [Total Sales], , DESC)

Top 5 Products Flag =
IF([Product Sales Rank] <= 5, "Top 5", "Other")
```

## Region-Level Measures

```DAX
Region Profit Margin % =
DIVIDE(
    CALCULATE([Total Profit]),
    CALCULATE([Total Sales])
)
```

## Suggested Dashboard Layout (matches resume bullet: "monitor sales, profit, regional performance, and product-category trends")

| Visual | Fields |
|---|---|
| KPI Cards (top row) | Total Sales, Total Profit, Profit Margin %, Total Orders |
| Line Chart | OrderDate (Month) on X-axis, Total Sales on Y-axis — revenue trend |
| Bar Chart | Region on X-axis, Total Sales / Total Profit on Y-axis |
| Donut/Bar Chart | ProductCategory, Total Sales — category mix |
| Table/Matrix | Top 10 Customers: Customer Name, Total Sales, Order Count |
| Slicers | Region, ProductCategory, Date Range |

Export the finished report as `SalesPerformanceDashboard.pbix` and add it to the `powerbi/` folder before pushing to GitHub (GitHub renders a preview thumbnail if you also attach a screenshot — see `dashboard_description.md`).
