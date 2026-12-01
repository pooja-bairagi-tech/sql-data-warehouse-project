
# SQL Data Warehouse Architecture Diagram

## 1. High-Level Architecture

```mermaid
flowchart TD
    A[CRM Source Files]
    B[ERP Source Files]

    A --> C[Bronze Layer]
    B --> C

    C --> D[Silver Layer]
    D --> E[Gold Layer]

    E --> F[Customer Dimension]
    E --> G[Product Dimension]
    E --> H[Sales Fact View]

    F --> I[Reporting and Analytics]
    G --> I
    H --> I
```

## 2. Source-to-Bronze Data Mapping

```mermaid
flowchart LR
    A[cust_info.csv] --> B[crm_cust_info]
    C[prd_info.csv] --> D[crm_prd_info]
    E[sales_details.csv] --> F[crm_sales_details]

    G[CUST_AZ12.csv] --> H[erp_cust_az12]
    J[LOC_A101.csv] --> K[erp_loc_a101]
    L[PX_CAT_G1V2.csv] --> M[erp_px_cat_g1v2]
```

## 3. Data Transformation Flow

```mermaid
flowchart TD
    A[CSV Datasets] --> B[BULK INSERT]
    B --> C[Bronze Tables]
    C --> D[Silver Loading Procedure]
    D --> E[Silver Tables]
    E --> F[Gold Views]
    F --> G[Business Reporting]
```

## 4. Gold Layer Data Model

```mermaid
erDiagram
    DIM_CUSTOMERS ||--o{ FACT_SALES : places
    DIM_PRODUCTS ||--o{ FACT_SALES : contains

    DIM_CUSTOMERS {
        int customer_key
        int customer_id
        string first_name
        string last_name
        string country
    }

    DIM_PRODUCTS {
        int product_key
        int product_id
        string product_name
        string category
        string subcategory
    }

    FACT_SALES {
        string order_number
        int customer_key
        int product_key
        date order_date
        int sales_amount
        int quantity
    }
```

Note: This diagram represents the intended analytical relationships and the columns exposed by the Gold views.
