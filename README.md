# SQL Data Warehouse Project

## Project Overview
This project demonstrates the development of a SQL Server-based Data Warehouse using a Medallion Architecture (Bronze, Silver, and Gold layers).

The objective is to consolidate data from CRM and ERP source systems, perform data cleansing and transformation, and prepare structured data for analytical reporting.

## Architecture

The project follows a three-layer Medallion Architecture:

- **Bronze Layer:** Stores raw data loaded from source CSV files.
- **Silver Layer:** Cleans, standardizes, and transforms the raw data.
- **Gold Layer:** Provides business-ready views for reporting and analytics.

## Repository Structure

```text
sql-data-warehouse-project/
│
├── datasets/
│
├── docs/
│
├── scripts/
│   ├── init_database.sql
│   ├── bronze/
│   │   └── proc_load_bronze.sql
│   ├── silver/
│   │   └── proc_load_silver.sql
│   └── gold/
│       └── ddl_gold.sql
│
└── tests/
    └── quality_checks.sql
```

## Technologies Used
- Microsoft SQL Server
- SQL
- SQL Server Management Studio (SSMS)
- Git and GitHub
- CSV datasets

## Key Features
- Database and schema initialization
- Stored procedures for Bronze and Silver data loading
- Data cleansing and standardization
- Gold-layer dimensional views
- Data quality validation queries
- Medallion Architecture implementation

## Learning Outcomes
- Understanding Data Warehouse architecture
- Working with multiple source systems
- Writing SQL queries and stored procedures
- Implementing data transformation workflows
- Creating analytical views
- Performing data quality checks

## Project Reference
This project follows concepts and learning materials from Data With Baraa's SQL Data Warehouse course. Tutorial-derived material should be credited to its original author.

## Author
Pooja Bairagi

GitHub: https://github.com/pooja-bairagi-tech

LinkedIn: https://www.linkedin.com/in/pooja-bairagi/
