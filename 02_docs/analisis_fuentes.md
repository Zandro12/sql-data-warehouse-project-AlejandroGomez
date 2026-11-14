# Análisis de fuentes

CRM
- cust_info: 18,493 filas. cst_id con 4 vacíos. Nombres y apellidos con espacios sobrantes (17 y 22). cst_gndr vacío en 4,578 filas.
- prd_info: 397 filas. prd_cost vacío en 2. prd_line con espacios en 380 filas. prd_end_dt vacío en 197 (productos vigentes).
- sales_details: 60,398 filas. sls_sales vacío en 8 y sls_price vacío en 7.

ERP
- CUST_AZ12: 18,483 filas. GEN vacío en 1,476 y con espacios en 6.
- LOC_A101: 18,484 filas. CNTRY vacío en 337 y con espacios en 5.
- PX_CAT_G1V2: 37 filas. Sin vacíos ni espacios.

Notas
- Bronze carga los datos tal cual, sin limpiar.
- Los problemas de espacios, vacíos y formatos se resuelven en Silver.
- Las llaves de unión están en la sección de arquitectura.