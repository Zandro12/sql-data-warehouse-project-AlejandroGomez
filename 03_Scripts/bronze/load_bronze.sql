USE DataWarehouse;
GO

CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN
    DECLARE @base_path NVARCHAR(260) = N'C:\Users\aleja\OneDrive\Documents\IIICuatri26\BDAVANZADA\sql-data-warehouse-project-AlejandroGomez\01_datasets\';
    DECLARE @sql NVARCHAR(MAX);
    DECLARE @start DATETIME2 = SYSDATETIME();

    BEGIN TRY
        PRINT '== Cargando capa Bronze ==';

        -- CRM
        TRUNCATE TABLE bronze.crm_cust_info;
        SET @sql = N'BULK INSERT bronze.crm_cust_info FROM ''' + @base_path + N'source_crm\cust_info.csv'' WITH (FIRSTROW = 2, FIELDTERMINATOR = '','', CODEPAGE = ''65001'', TABLOCK);';
        EXEC(@sql);

        TRUNCATE TABLE bronze.crm_prd_info;
        SET @sql = N'BULK INSERT bronze.crm_prd_info FROM ''' + @base_path + N'source_crm\prd_info.csv'' WITH (FIRSTROW = 2, FIELDTERMINATOR = '','', CODEPAGE = ''65001'', TABLOCK);';
        EXEC(@sql);

        TRUNCATE TABLE bronze.crm_sales_details;
        SET @sql = N'BULK INSERT bronze.crm_sales_details FROM ''' + @base_path + N'source_crm\sales_details.csv'' WITH (FIRSTROW = 2, FIELDTERMINATOR = '','', CODEPAGE = ''65001'', TABLOCK);';
        EXEC(@sql);

        -- ERP
        TRUNCATE TABLE bronze.erp_cust_az12;
        SET @sql = N'BULK INSERT bronze.erp_cust_az12 FROM ''' + @base_path + N'source_erp\CUST_AZ12.csv'' WITH (FIRSTROW = 2, FIELDTERMINATOR = '','', CODEPAGE = ''65001'', TABLOCK);';
        EXEC(@sql);

        TRUNCATE TABLE bronze.erp_loc_a101;
        SET @sql = N'BULK INSERT bronze.erp_loc_a101 FROM ''' + @base_path + N'source_erp\LOC_A101.csv'' WITH (FIRSTROW = 2, FIELDTERMINATOR = '','', CODEPAGE = ''65001'', TABLOCK);';
        EXEC(@sql);

        TRUNCATE TABLE bronze.erp_px_cat_g1v2;
        SET @sql = N'BULK INSERT bronze.erp_px_cat_g1v2 FROM ''' + @base_path + N'source_erp\PX_CAT_G1V2.csv'' WITH (FIRSTROW = 2, FIELDTERMINATOR = '','', CODEPAGE = ''65001'', TABLOCK);';
        EXEC(@sql);

        PRINT 'Carga Bronze completada en ' + CAST(DATEDIFF(SECOND, @start, SYSDATETIME()) AS NVARCHAR(10)) + ' s';
    END TRY
    BEGIN CATCH
        PRINT 'Error en load_bronze: ' + ERROR_MESSAGE();
        THROW;
    END CATCH
END;
GO  