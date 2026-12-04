# SQL Data Warehouse — Integración Comercial y Operativa

Almacén de datos analítico construido en SQL Server para unificar información dispersa entre sistemas comerciales (CRM) y sistemas operativos (ERP) en un modelo único orientado a consulta e inteligencia de negocio.

En entornos donde ventas, catálogo de productos y datos maestros de clientes viven en plataformas separadas con criterios distintos, el análisis directo sobre las bases transaccionales suele producir métricas inconsistentes. Este proyecto consolida esas fuentes bajo una arquitectura por capas de refinamiento progresivo (*Medallion*) hasta entregar un modelo dimensional limpio para reportería.

## Qué resuelve el modelo

- **Unificación de fuentes dispares**: integración de registros de clientes, líneas de producto, categorías operativas, ubicación geográfica e historial de transacciones comerciales.
- **Calidad y estandarización de datos**: depuración de duplicados, normalización de catálogos, homologación de claves entre sistemas y tratamiento de valores nulos o fuera de rango antes del análisis.
- **Modelo analítico en estrella**: separación clara entre dimensiones de negocio (clientes y productos enriquecidos) y hechos de ventas listos para herramientas de BI y consultas ejecutivas.
- **Trazabilidad entre etapas**: separación estricta entre la ingesta fiel al origen (*Bronze*), la capa estandarizada (*Silver*) y las vistas analíticas finales (*Gold*).

## Tecnologías principales

`SQL Server` · `T-SQL` · `Data Warehousing` · `Modelado Dimensional`
