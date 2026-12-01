
USE DataWarehouse;
GO

-- =============================================
-- SILVER LAYER DATA QUALITY CHECKS
-- =============================================

-- 1. Check duplicate customer IDs
SELECT cst_id, COUNT(*) AS duplicate_count
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1;

-- 2. Check missing customer names
SELECT *
FROM silver.crm_cust_info
WHERE cst_firstname IS NULL
   OR cst_lastname IS NULL;

-- 3. Check duplicate product IDs
SELECT prd_id, COUNT(*) AS duplicate_count
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1;

-- 4. Check products with negative costs
SELECT *
FROM silver.crm_prd_info
WHERE prd_cost < 0;

-- 5. Check invalid sales dates
SELECT *
FROM silver.crm_sales_details
WHERE sls_order_dt IS NULL
   OR sls_ship_dt IS NULL
   OR sls_due_dt IS NULL;

-- 6. Check invalid customer references
SELECT s.*
FROM silver.crm_sales_details s
LEFT JOIN silver.crm_cust_info c
    ON s.sls_cust_id = c.cst_id
WHERE c.cst_id IS NULL;
GO
