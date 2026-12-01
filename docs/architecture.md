
# Data Warehouse Architecture

## 1. Overview

This project uses a three-layer Medallion Architecture to build a SQL Server Data Warehouse.

The architecture separates raw data ingestion, data cleansing, and business-ready analytical data.

## 2. Architecture Layers

### Bronze Layer
- Stores raw data from CRM and ERP source systems.
- Loads data from CSV files.
- Preserves source-level information.
- Uses BULK INSERT for data ingestion.

### Silver Layer
- Cleans and standardizes raw data.
- Handles missing and inconsistent values.
- Applies data transformations.
- Prepares reliable data for analysis.

### Gold Layer
- Contains business-ready views.
- Organizes data using a dimensional model.
- Includes customer and product dimensions.
- Provides a sales fact view for reporting.

## 3. Data Sources

### CRM
- Customer Information
- Product Information
- Sales Details

### ERP
- Customer Information
- Location Information
- Product Category Information

## 4. Technology Stack

- Microsoft SQL Server
- SQL Server Management Studio
- SQL
- Git
- GitHub
- CSV Files

## 5. Architecture Flow

Source CSV Files
       |
       v
Bronze Layer
       |
       v
Silver Layer
       |
       v
Gold Layer
       |
       v
Reporting and Analytics

## 6. Expected Outcome

A centralized and structured Data Warehouse that supports analytical queries and business reporting.
