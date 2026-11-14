# Flujo de datos Bronze

CSV (01_datasets)
  ↓ bronze.load_bronze (TRUNCATE + BULK INSERT)
Tablas bronze en DataWarehouse

Tablas:
- crm_cust_info ← cust_info.csv
- crm_prd_info ← prd_info.csv
- crm_sales_details ← sales_details.csv
- erp_cust_az12 ← CUST_AZ12.csv
- erp_loc_a101 ← LOC_A101.csv
- erp_px_cat_g1v2 ← PX_CAT_G1V2.csv

Carga: completa (se trunca antes de cargar).
Transformaciones: ninguna.