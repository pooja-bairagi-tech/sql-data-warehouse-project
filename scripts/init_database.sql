/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    This script creates a new database called 'DataWarehouse'.
    If the database already exists, it will be dropped and
    recreated.

WARNING:
    Running this script will delete the existing DataWarehouse
    database and all its data.
*/

USE master;
GO

-- Drop and recreate the DataWarehouse database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END;
GO

-- Create the DataWarehouse database
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Create Bronze, Silver and Gold schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
