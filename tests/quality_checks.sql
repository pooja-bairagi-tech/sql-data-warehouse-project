USE DataWarehouse;
GO

-- =============================================
-- DATA QUALITY CHECKS
-- =============================================

-- 1. Check duplicate customer IDs
SELECT
    cst_id,
    COUNT(*) AS duplicate_count
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1;


-- 2. Check NULL customer IDs
SELECT *
FROM silver.crm_cust_info
WHERE cst_id IS NULL;


-- 3. Check duplicate product keys
SELECT
    prd_key,
    COUNT(*) AS duplicate_count
FROM silver.crm_prd_info
GROUP BY prd_key
HAVING COUNT(*) > 1;


-- 4. Check NULL product keys
SELECT *
FROM silver.crm_prd_info
WHERE prd_key IS NULL;


-- 5. Check invalid sales records
SELECT *
FROM silver.crm_sales_details
WHERE sls_ord_num IS NULL
   OR sls_prd_key IS NULL
   OR sls_cust_id IS NULL;


-- 6. Check negative or zero sales quantities
SELECT *
FROM silver.crm_sales_details
WHERE sls_quantity <= 0;


-- 7. Check Gold layer record counts
SELECT 'Customers' AS table_name, COUNT(*) AS total_records
FROM gold.dim_customers

UNION ALL

SELECT 'Products', COUNT(*)
FROM gold.dim_products

UNION ALL

SELECT 'Sales', COUNT(*)
FROM gold.fact_sales;
GO
