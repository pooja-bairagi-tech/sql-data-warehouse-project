
# Data Warehouse Naming Conventions

## 1. General Rules

- Use lowercase letters for database objects.
- Use underscores to separate words.
- Use meaningful and descriptive names.
- Avoid spaces and special characters in object names.

## 2. Database Schemas

The project uses three schemas:

| Schema | Purpose |
|---|---|
| bronze | Stores raw source data |
| silver | Stores cleaned and transformed data |
| gold | Stores business-ready analytical objects |

## 3. Table Naming

Tables use the source system prefix.

| Prefix | Meaning |
|---|---|
| crm_ | Customer Relationship Management |
| erp_ | Enterprise Resource Planning |

Examples:
- crm_cust_info
- crm_prd_info
- crm_sales_details
- erp_cust_az12
- erp_loc_a101
- erp_px_cat_g1v2

## 4. Column Naming

Column names use descriptive abbreviations and prefixes.

Examples:
- cst_id: Customer ID
- cst_key: Customer business key
- prd_id: Product ID
- prd_key: Product key
- sls_ord_num: Sales order number

## 5. Gold Layer Naming

Gold objects use dimensional modeling terminology.

| Prefix | Meaning |
|---|---|
| dim_ | Dimension |
| fact_ | Fact |

Examples:
- dim_customers
- dim_products
- fact_sales

## 6. Stored Procedures

Loading procedures use the load_ prefix.

Examples:
- bronze.load_bronze
- silver.load_silver
