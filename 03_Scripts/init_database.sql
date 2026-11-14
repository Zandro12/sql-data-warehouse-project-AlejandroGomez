/*
Crea la base de datos DataWarehouse y los esquemas
bronze, silver y gold.
*/

USE master;
GO

IF DB_ID('DataWarehouse') IS NULL CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

IF SCHEMA_ID('bronze') IS NULL EXEC('CREATE SCHEMA bronze');
GO
IF SCHEMA_ID('silver') IS NULL EXEC('CREATE SCHEMA silver');
GO
IF SCHEMA_ID('gold') IS NULL EXEC('CREATE SCHEMA gold');
GO