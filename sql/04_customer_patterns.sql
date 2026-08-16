-- ============================================================
-- Sales Performance Analysis Dashboard
-- Script 04: Customer Purchasing Pattern Analysis
-- ============================================================

USE sales_analysis;

-- Top 10 customers by total spend
SELECT
    customer_id,
    customer_name,
    region,
    SUM(sales_amount) AS total_spend,
    COUNT(*) AS total_orders,
    ROUND(AVG(sales_amount), 2) AS avg_order_value
FROM sales_clean
GROUP BY customer_id, customer_name, region
ORDER BY total_spend DESC
LIMIT 10;

-- Customer purchase frequency segmentation (basic RFM-style bucketing)
SELECT
    customer_id,
    customer_name,
    COUNT(*) AS order_count,
    CASE
        WHEN COUNT(*) >= 10 THEN 'High Frequency'
        WHEN COUNT(*) BETWEEN 5 AND 9 THEN 'Medium Frequency'
        ELSE 'Low Frequency'
    END AS frequency_segment
FROM sales_clean
GROUP BY customer_id, customer_name
ORDER BY order_count DESC;

-- Category preference by region (cross-tab style: what each region buys most)
SELECT
    region,
    product_category,
    SUM(sales_amount) AS revenue,
    RANK() OVER (PARTITION BY region ORDER BY SUM(sales_amount) DESC) AS category_rank_in_region
FROM sales_clean
GROUP BY region, product_category
ORDER BY region, category_rank_in_region;

-- Customers with no repeat purchase (single-order customers — retention risk)
SELECT customer_id, customer_name, COUNT(*) AS order_count
FROM sales_clean
GROUP BY customer_id, customer_name
HAVING COUNT(*) = 1;
