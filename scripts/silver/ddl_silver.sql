
USE DataWarehouse;
GO

-- Create Silver Schema if it does not exist
IF NOT EXISTS (
    SELECT 1 FROM sys.schemas WHERE name = 'silver'
)
    EXEC('CREATE SCHEMA silver');
GO

-- CRM: Customer Information
IF OBJECT_ID('silver.crm_cust_info', 'U') IS NULL
BEGIN
    CREATE TABLE silver.crm_cust_info (
        cst_id INT,
        cst_key NVARCHAR(50),
        cst_firstname NVARCHAR(50),
        cst_lastname NVARCHAR(50),
        cst_marital_status NVARCHAR(50),
        cst_gndr NVARCHAR(50),
        cst_create_date DATE
    );
END;
GO

-- CRM: Product Information
IF OBJECT_ID('silver.crm_prd_info', 'U') IS NULL
BEGIN
    CREATE TABLE silver.crm_prd_info (
        prd_id INT,
        cat_id NVARCHAR(50),
        prd_key NVARCHAR(50),
        prd_nm NVARCHAR(50),
        prd_cost INT,
        prd_line NVARCHAR(50),
        prd_start_dt DATE,
        prd_end_dt DATE
    );
END;
GO

-- CRM: Sales Details
IF OBJECT_ID('silver.crm_sales_details', 'U') IS NULL
BEGIN
    CREATE TABLE silver.crm_sales_details (
        sls_ord_num NVARCHAR(50),
        sls_prd_key NVARCHAR(50),
        sls_cust_id INT,
        sls_order_dt DATE,
        sls_ship_dt DATE,
        sls_due_dt DATE,
        sls_sales INT,
        sls_quantity INT,
        sls_price INT
    );
END;
GO

-- ERP: Customer Information
IF OBJECT_ID('silver.erp_cust_az12', 'U') IS NULL
BEGIN
    CREATE TABLE silver.erp_cust_az12 (
        CID NVARCHAR(50),
        BDATE DATE,
        GEN NVARCHAR(50)
    );
END;
GO

-- ERP: Location Information
IF OBJECT_ID('silver.erp_loc_a101', 'U') IS NULL
BEGIN
    CREATE TABLE silver.erp_loc_a101 (
        CID NVARCHAR(50),
        CNTRY NVARCHAR(50)
    );
END;
GO

-- ERP: Product Category Information
IF OBJECT_ID('silver.erp_px_cat_g1v2', 'U') IS NULL
BEGIN
    CREATE TABLE silver.erp_px_cat_g1v2 (
        ID NVARCHAR(50),
        CAT NVARCHAR(50),
        SUBCAT NVARCHAR(50),
        MAINTENANCE NVARCHAR(50)
    );
END;
GO
