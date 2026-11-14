# Arquitectura

Capas:
- Bronze: datos crudos, tablas, carga completa
- Silver: datos limpios y estandarizados, tablas, carga completa
- Gold: datos analíticos, vistas en estrella

Flujo:
CSV (CRM, ERP) → Bronze → Silver → Gold

Base:
- DataWarehouse (esquemas bronze, silver, gold)

Relaciones CRM:
- crm_sales_details.prd_key → crm_prd_info.prd_key
- crm_sales_details.cst_id → crm_cust_info.cst_id

Relaciones ERP:
- erp_px_cat_g1v2.id → crm_prd_info (categoría de producto)
- erp_cust_az12.cid → crm_cust_info.cst_key (fecha de nacimiento)
- erp_loc_a101.cid → crm_cust_info.cst_key (país)

Gold (previsto):
- dim_customers
- dim_products
- fact_sales