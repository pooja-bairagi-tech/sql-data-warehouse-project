# SQL Data Warehouse Project

End-to-end SQL Data Warehouse project using Microsoft SQL Server, ETL, and Medallion Architecture.

## Project Overview

This project demonstrates the development of a SQL Server Data Warehouse using the Medallion Architecture (Bronze, Silver, and Gold layers).

The objective is to integrate data from CRM and ERP source systems, perform data cleansing and transformation, and create business-ready datasets for analytical reporting.

## Project Architecture

The project follows a three-layer architecture:

| Layer | Description |
|---|---|
| Bronze | Stores raw data from CRM and ERP source files |
| Silver | Cleans, standardizes, and transforms raw data |
| Gold | Provides business-ready dimensional views for analytics |

## Architecture Flow

```mermaid
flowchart TD
    A[CRM CSV Files] --> C[Bronze Layer]
    B[ERP CSV Files] --> C
    C --> D[Silver Layer]
    D --> E[Gold Layer]
    E --> F[Customer Dimension]
    E --> G[Product Dimension]
    E --> H[Sales Fact View]
    F --> I[Reporting and Analytics]
    G --> I
    H --> I
```

## Technologies Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL
- Git and GitHub
- CSV Datasets
- Medallion Architecture
- Dimensional Modeling

## Data Sources

The project integrates six CSV datasets from two source systems.

**CRM Sources**
- `cust_info.csv`
- `prd_info.csv`
- `sales_details.csv`

**ERP Sources**
- `CUST_AZ12.csv`
- `LOC_A101.csv`
- `PX_CAT_G1V2.csv`

## Repository Structure

```text
sql-data-warehouse-project/
│
├── datasets/
│   ├── source_crm/
│   │   ├── cust_info.csv
│   │   ├── prd_info.csv
│   │   └── sales_details.csv
│   │
│   └── source_erp/
│       ├── CUST_AZ12.csv
│       ├── LOC_A101.csv
│       └── PX_CAT_G1V2.csv
│
├── docs/
│   ├── architecture.md
│   ├── architecture_diagram.md
│   ├── data_flow.md
│   ├── data_catalog.md
│   ├── naming_conventions.md
│   └── project_requirements.md
│
├── scripts/
│   ├── init_database.sql
│   ├── bronze/
│   │   ├── ddl_bronze.sql
│   │   └── proc_load_bronze.sql
│   │
│   ├── silver/
│   │   ├── ddl_silver.sql
│   │   └── proc_load_silver.sql
│   │
│   └── gold/
│       └── ddl_gold.sql
│
├── tests/
│   ├── quality_checks.sql
│   ├── silver_quality_checks.sql
│   └── gold_quality_checks.sql
│
├── .gitignore
└── README.md
```

## Key Features

- Database and schema initialization
- Automated Bronze layer data loading using stored procedures
- Silver layer data cleansing and transformation
- CRM and ERP data integration
- Gold layer dimensional views
- Customer and product dimensions
- Sales fact view
- Data quality validation queries
- Project architecture and technical documentation

## Data Warehouse Layers

### Bronze Layer
- Loads raw CRM and ERP data.
- Uses SQL Server BULK INSERT.
- Maintains source-level data structures.

### Silver Layer
- Performs data cleansing.
- Standardizes customer and product information.
- Handles data transformations.
- Prepares structured data for analytical use.

### Gold Layer
- Creates customer dimension views.
- Creates product dimension views.
- Creates sales fact views.
- Supports business reporting and analysis.

## Documentation

The `docs` folder contains:
- Data Warehouse architecture
- Architecture diagrams
- Data flow documentation
- Data catalog
- Naming conventions
- Project requirements

## Data Quality

The `tests` folder contains SQL validation queries for:
- Duplicate records
- Missing values
- Invalid sales records
- Referential integrity
- Gold layer dimension keys
- Sales record validation

## Learning Outcomes

Through this project, I explored:

- SQL Server database development
- Data Warehouse architecture
- ETL and data transformation concepts
- Stored procedures
- Data cleansing and standardization
- Dimensional modeling
- Data quality validation
- GitHub project documentation

## Project Reference

This project follows concepts and learning materials from **Data With Baraa's SQL Data Warehouse course**.

Original learning resource: https://github.com/DataWithBaraa/sql-data-warehouse-project

Tutorial-derived material is credited to its original author.

## Author

**Pooja Bairagi**

- GitHub: https://github.com/pooja-bairagi-tech
- LinkedIn: https://www.linkedin.com/in/pooja-bairagi/
