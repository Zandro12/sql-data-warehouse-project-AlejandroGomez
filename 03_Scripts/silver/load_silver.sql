USE DataWarehouse;
GO

CREATE OR ALTER PROCEDURE silver.load_silver
AS
BEGIN
    DECLARE @start DATETIME2 = SYSDATETIME();

    BEGIN TRY
        PRINT '== Cargando capa Silver ==';

        -- CRM: clientes (sin duplicados, se queda el registro más reciente)
        TRUNCATE TABLE silver.crm_cust_info;
        INSERT INTO silver.crm_cust_info (cst_id, cst_key, cst_firstname, cst_lastname, cst_marital_status, cst_gndr, cst_create_date)
        SELECT
            cst_id,
            TRIM(cst_key),
            TRIM(cst_firstname),
            TRIM(cst_lastname),
            CASE UPPER(TRIM(cst_marital_status))
                WHEN 'S' THEN 'Single'
                WHEN 'M' THEN 'Married'
                ELSE 'n/a'
            END,
            CASE UPPER(TRIM(cst_gndr))
                WHEN 'F' THEN 'Female'
                WHEN 'M' THEN 'Male'
                ELSE 'n/a'
            END,
            cst_create_date
        FROM (
            SELECT *,
                   ROW_NUMBER() OVER (PARTITION BY cst_id ORDER BY cst_create_date DESC) AS flag_last
            FROM bronze.crm_cust_info
            WHERE cst_id IS NOT NULL
        ) t
        WHERE flag_last = 1;

        -- CRM: productos (cat_id sale de los primeros 5 caracteres de la llave)
        TRUNCATE TABLE silver.crm_prd_info;
        INSERT INTO silver.crm_prd_info (prd_id, cat_id, prd_key, prd_nm, prd_cost, prd_line, prd_start_dt, prd_end_dt)
        SELECT
            prd_id,
            REPLACE(SUBSTRING(prd_key, 1, 5), '-', '_'),
            SUBSTRING(prd_key, 7, LEN(prd_key)),
            TRIM(prd_nm),
            ISNULL(prd_cost, 0),
            CASE UPPER(TRIM(prd_line))
                WHEN 'M' THEN 'Mountain'
                WHEN 'R' THEN 'Road'
                WHEN 'S' THEN 'Other Sales'
                WHEN 'T' THEN 'Touring'
                ELSE 'n/a'
            END,
            prd_start_dt,
            DATEADD(DAY, -1, LEAD(prd_start_dt) OVER (PARTITION BY prd_key ORDER BY prd_start_dt))
        FROM bronze.crm_prd_info;

        -- CRM: ventas (fechas yyyymmdd a DATE, 0 o inválidas quedan NULL)
        TRUNCATE TABLE silver.crm_sales_details;
        INSERT INTO silver.crm_sales_details (sls_ord_num, sls_prd_key, sls_cust_id, sls_order_dt, sls_ship_dt, sls_due_dt, sls_sales, sls_quantity, sls_price)
        SELECT
            TRIM(sls_ord_num),
            TRIM(sls_prd_key),
            sls_cust_id,
            TRY_CONVERT(DATE, CAST(sls_order_dt AS VARCHAR(8)), 112),
            TRY_CONVERT(DATE, CAST(sls_ship_dt AS VARCHAR(8)), 112),
            TRY_CONVERT(DATE, CAST(sls_due_dt AS VARCHAR(8)), 112),
            CASE
                WHEN sls_sales IS NULL OR sls_sales <= 0
                  OR sls_sales <> sls_quantity * ABS(sls_price)
                THEN sls_quantity * ABS(sls_price)
                ELSE sls_sales
            END,
            sls_quantity,
            CASE
                WHEN sls_price IS NULL OR sls_price <= 0
                THEN sls_sales / NULLIF(sls_quantity, 0)
                ELSE sls_price
            END
        FROM bronze.crm_sales_details;

        -- ERP: clientes (quita prefijo NAS, género estandarizado, fechas futuras a NULL)
        TRUNCATE TABLE silver.erp_cust_az12;
        INSERT INTO silver.erp_cust_az12 (cid, bdate, gen)
        SELECT
            CASE WHEN LEFT(TRIM(CID), 3) = 'NAS' THEN SUBSTRING(TRIM(CID), 4, LEN(CID)) ELSE TRIM(CID) END,
            CASE WHEN BDATE > GETDATE() THEN NULL ELSE BDATE END,
            CASE UPPER(TRIM(GEN))
                WHEN 'F' THEN 'Female'
                WHEN 'FEMALE' THEN 'Female'
                WHEN 'M' THEN 'Male'
                WHEN 'MALE' THEN 'Male'
                ELSE 'n/a'
            END
        FROM bronze.erp_cust_az12;

        -- ERP: ubicación (quita guion del ID, país estandarizado)
        TRUNCATE TABLE silver.erp_loc_a101;
        INSERT INTO silver.erp_loc_a101 (cid, cntry)
        SELECT
            REPLACE(TRIM(CID), '-', ''),
            CASE UPPER(TRIM(CNTRY))
                WHEN 'DE' THEN 'Germany'
                WHEN 'US' THEN 'United States'
                WHEN 'USA' THEN 'United States'
                WHEN '' THEN 'n/a'
                ELSE TRIM(CNTRY)
            END
        FROM bronze.erp_loc_a101;

        -- ERP: categorías
        TRUNCATE TABLE silver.erp_px_cat_g1v2;
        INSERT INTO silver.erp_px_cat_g1v2 (id, cat, subcat, maintenance)
        SELECT TRIM(ID), TRIM(CAT), TRIM(SUBCAT), TRIM(MAINTENANCE)
        FROM bronze.erp_px_cat_g1v2;

        PRINT 'Carga Silver completada en ' + CAST(DATEDIFF(SECOND, @start, SYSDATETIME()) AS NVARCHAR(10)) + ' s';
    END TRY
    BEGIN CATCH
        PRINT 'Error en load_silver: ' + ERROR_MESSAGE();
        THROW;
    END CATCH
END;
GO