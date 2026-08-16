-- ============================================================
-- Sales Performance Analysis Dashboard
-- Script 02: Data Cleaning & Transformation
-- ============================================================

USE sales_analysis;

-- 1. Remove exact duplicate rows
DELETE r1 FROM sales_raw r1
INNER JOIN sales_raw r2
WHERE r1.order_id = r2.order_id
  AND r1.customer_id = r2.customer_id
  AND r1.order_date_raw = r2.order_date_raw
  AND r1.product = r2.product
  AND r1.rowid > r2.rowid;
  -- Note: if the table has no surrogate key, dedupe in a staging step instead:
  -- CREATE TABLE sales_dedup AS SELECT DISTINCT * FROM sales_raw;

-- 2. Flag and remove rows with missing Customer ID (data quality issue)
SELECT * FROM sales_raw WHERE customer_id IS NULL OR TRIM(customer_id) = '';
DELETE FROM sales_raw WHERE customer_id IS NULL OR TRIM(customer_id) = '';

-- 3. Standardize Region (trim spaces, fix casing, fix abbreviations)
UPDATE sales_raw
SET region_raw = CASE
    WHEN LOWER(TRIM(region_raw)) IN ('hyd', 'hyderabad') THEN 'Hyderabad'
    WHEN LOWER(TRIM(region_raw)) = 'bangalore' THEN 'Bangalore'
    WHEN LOWER(TRIM(region_raw)) = 'chennai' THEN 'Chennai'
    WHEN LOWER(TRIM(region_raw)) = 'mumbai' THEN 'Mumbai'
    WHEN LOWER(TRIM(region_raw)) = 'pune' THEN 'Pune'
    WHEN LOWER(TRIM(region_raw)) = 'delhi' THEN 'Delhi'
    ELSE TRIM(region_raw)
END;

-- 4. Create a clean, analysis-ready table with correct data types
DROP TABLE IF EXISTS sales_clean;

CREATE TABLE sales_clean AS
SELECT
    order_id,
    -- Parse the 3 known raw date formats into a proper DATE
    CASE
        WHEN order_date_raw REGEXP '^[0-9]{2}-[0-9]{2}-[0-9]{4}$'
            THEN STR_TO_DATE(order_date_raw, '%d-%m-%Y')
        WHEN order_date_raw REGEXP '^[0-9]{2}/[0-9]{2}/[0-9]{2}$'
            THEN STR_TO_DATE(order_date_raw, '%d/%m/%y')
        ELSE STR_TO_DATE(order_date_raw, '%M %d, %Y')
    END AS order_date,
    customer_id,
    customer_name,
    region_raw AS region,
    product_category,
    product,
    quantity,
    unit_price,
    -- Strip currency symbol/commas, handle bracketed negatives
    CAST(
        REPLACE(REPLACE(REPLACE(REPLACE(sales_raw, '₹',''), ',',''), '(',''), ')','')
        AS DECIMAL(10,2)
    ) AS sales_amount,
    CASE
        WHEN profit_raw LIKE '(%' THEN
            -CAST(REPLACE(REPLACE(REPLACE(REPLACE(profit_raw,'₹',''),',',''),'(',''),')','') AS DECIMAL(10,2))
        ELSE
            CAST(REPLACE(REPLACE(REPLACE(REPLACE(profit_raw,'₹',''),',',''),'(',''),')','') AS DECIMAL(10,2))
    END AS profit
FROM sales_raw;

-- 5. Sanity check
SELECT COUNT(*) AS total_rows FROM sales_clean;
SELECT * FROM sales_clean LIMIT 10;
