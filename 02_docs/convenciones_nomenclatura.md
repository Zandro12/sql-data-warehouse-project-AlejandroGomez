# Convenciones de nomenclatura

General:
- snake_case, minúsculas
- Nombres en inglés
- No usar palabras reservadas de SQL

Bronze y Silver:
- `<sistema>_<entidad>`
- Mismo nombre que el original
- Ejemplos: crm_cust_info, erp_loc_a101

Gold:
- `<categoria>_<entidad>`
- Categorías: dim (dimensión), fact (hechos), report (reportes)
- Ejemplos: dim_customers, dim_products, fact_sales

Claves subrogadas:
- `<tabla>_key`
- Ejemplo: customer_key

Columnas técnicas:
- Prefijo `dwh_`
- Ejemplo: dwh_load_date

Procedimientos de carga:
- `load_<capa>`
- Ejemplos: load_bronze, load_silver, load_gold