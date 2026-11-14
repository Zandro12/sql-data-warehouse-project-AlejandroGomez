# Requerimientos

Objetivo: almacén de datos en SQL Server con ventas consolidadas para reportes y decisiones.

Alcance:
- Solo el dataset más reciente
- Sin historial
- Arquitectura Medallion (Bronze, Silver, Gold)

Fuentes:
- CRM: cust_info, prd_info, sales_details
- ERP: CUST_AZ12, LOC_A101, PX_CAT_G1V2

Requerimientos:
1. Bronze: cargar los 6 CSV tal cual en DW_Bronze
2. Silver: limpiar y arreglar calidad de datos
3. Silver/Gold: unir CRM y ERP en un solo modelo
4. Gold: vistas en estrella (dimensiones y hechos)
5. Documentar el modelo para negocio y analistas

Notas:
- SQL Server
- Nombres en inglés, snake_case
- Commits por tarea
- Bronze y Silver con carga completa (truncar y cargar)