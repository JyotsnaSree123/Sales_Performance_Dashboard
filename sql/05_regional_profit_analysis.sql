-- ============================================================
-- Sales Performance Analysis Dashboard
-- Script 05: Regional Performance & Profit Analysis
-- ============================================================

USE sales_analysis;

-- Regional performance summary (for the Power BI regional map/bar chart)
SELECT
    region,
    SUM(sales_amount)  AS total_revenue,
    SUM(profit)         AS total_profit,
    ROUND(SUM(profit) / SUM(sales_amount) * 100, 2) AS profit_margin_pct,
    COUNT(*)            AS total_orders,
    ROUND(AVG(sales_amount), 2) AS avg_order_value
FROM sales_clean
GROUP BY region
ORDER BY total_revenue DESC;

-- Region + Category combined performance (identifies underperforming combos)
SELECT
    region,
    product_category,
    SUM(sales_amount) AS revenue,
    SUM(profit)        AS profit,
    ROUND(SUM(profit) / SUM(sales_amount) * 100, 2) AS margin_pct
FROM sales_clean
GROUP BY region, product_category
ORDER BY region, revenue DESC;

-- Lowest-margin region/category combinations — improvement opportunities
SELECT
    region,
    product_category,
    ROUND(SUM(profit) / SUM(sales_amount) * 100, 2) AS margin_pct
FROM sales_clean
GROUP BY region, product_category
HAVING margin_pct < 20
ORDER BY margin_pct ASC;

-- Regional rank by revenue (window function)
SELECT
    region,
    SUM(sales_amount) AS total_revenue,
    RANK() OVER (ORDER BY SUM(sales_amount) DESC) AS revenue_rank
FROM sales_clean
GROUP BY region;
