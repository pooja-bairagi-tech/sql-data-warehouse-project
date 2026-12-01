
USE DataWarehouse;
GO

-- =============================================
-- GOLD LAYER DATA QUALITY CHECKS
-- =============================================

-- 1. Check duplicate customer keys
SELECT customer_key, COUNT(*) AS duplicate_count
FROM gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1;

-- 2. Check duplicate product keys
SELECT product_key, COUNT(*) AS duplicate_count
FROM gold.dim_products
GROUP BY product_key
HAVING COUNT(*) > 1;

-- 3. Check missing customer keys in sales
SELECT *
FROM gold.fact_sales
WHERE customer_key IS NULL;

-- 4. Check missing product keys in sales
SELECT *
FROM gold.fact_sales
WHERE product_key IS NULL;

-- 5. Check total sales records
SELECT COUNT(*) AS total_sales_records
FROM gold.fact_sales;

-- 6. Check sales totals
SELECT
    SUM(sales_amount) AS total_sales,
    SUM(quantity) AS total_quantity
FROM gold.fact_sales;
GO
