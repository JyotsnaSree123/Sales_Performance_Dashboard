-- ============================================================
-- Sales Performance Analysis Dashboard
-- Script 03: Revenue Trend Analysis
-- ============================================================

USE sales_analysis;

-- Total revenue and profit overview
SELECT
    SUM(sales_amount) AS total_revenue,
    SUM(profit) AS total_profit,
    ROUND(SUM(profit) / SUM(sales_amount) * 100, 2) AS profit_margin_pct,
    ROUND(AVG(sales_amount), 2) AS avg_order_value
FROM sales_clean;

-- Revenue by Product Category (identifies top-performing category)
SELECT
    product_category,
    SUM(sales_amount) AS total_revenue,
    SUM(profit) AS total_profit,
    COUNT(*) AS order_count
FROM sales_clean
GROUP BY product_category
ORDER BY total_revenue DESC;

-- Monthly revenue trend (for the line chart in Power BI)
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS order_month,
    SUM(sales_amount) AS monthly_revenue
FROM sales_clean
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY order_month;

-- Top 5 products by revenue
SELECT
    product,
    product_category,
    SUM(sales_amount) AS total_revenue,
    SUM(quantity) AS units_sold
FROM sales_clean
GROUP BY product, product_category
ORDER BY total_revenue DESC
LIMIT 5;

-- Month-over-month growth rate
WITH monthly AS (
    SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month,
           SUM(sales_amount) AS revenue
    FROM sales_clean
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)
SELECT
    order_month,
    revenue,
    LAG(revenue) OVER (ORDER BY order_month) AS prev_month_revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY order_month))
        / LAG(revenue) OVER (ORDER BY order_month) * 100, 2
    ) AS mom_growth_pct
FROM monthly
ORDER BY order_month;
