# Arquitectura

Capas:
- Bronze: datos crudos, tablas, carga completa
- Silver: datos limpios, tablas, carga completa
- Gold: vistas en estrella

Flujo:
CSV (CRM, ERP) → Bronze → Silver → Gold

Bases:
- DW_Bronze
- DW_Silver
- DW_Gold

Fuentes CRM:
- crm_cust_info
- crm_prd_info
- crm_sales_details

Fuentes ERP:
- erp_cust_az12
- erp_loc_a101
- erp_px_cat_g1v2

Gold (previsto):
- dim_customers
- dim_products
- fact_sales