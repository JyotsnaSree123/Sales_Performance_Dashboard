-- ============================================================
-- Sales Performance Analysis Dashboard
-- Script 01: Table creation (raw staging table)
-- Tech: MySQL
-- ============================================================

CREATE DATABASE IF NOT EXISTS sales_analysis;
USE sales_analysis;

DROP TABLE IF EXISTS sales_raw;

CREATE TABLE sales_raw (
    order_id            VARCHAR(20),
    order_date_raw       VARCHAR(30),
    customer_id          VARCHAR(20),
    customer_name        VARCHAR(100),
    region_raw           VARCHAR(50),
    product_category     VARCHAR(50),
    product              VARCHAR(100),
    quantity              INT,
    unit_price            DECIMAL(10,2),
    sales_raw             VARCHAR(30),
    profit_raw            VARCHAR(30)
);

-- Load data (adjust path as per your MySQL server's secure_file_priv setting)
-- LOAD DATA INFILE 'sales_data_raw.csv'
-- INTO TABLE sales_raw
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;
