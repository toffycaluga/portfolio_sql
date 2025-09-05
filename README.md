# M5 – Evaluación de Portafolio (SQL / MySQL 8+)

Este repositorio demuestra dominio de **BD relacionales**: DDL, DML, consultas (SELECT/WHERE/JOIN/GROUP BY), **transacciones ACID**, **integridad referencial** y **modelado ER**.

## Cómo ejecutar

1. Crear BD y tablas  
   - `mysql -u tu_usuario -p < 02_ddl/01_create_database.sql`  
   - `mysql -u tu_usuario -p portfolio_store_db < 02_ddl/02_create_tables.sql`

2. Insertar datos de ejemplo  
   - `mysql -u tu_usuario -p portfolio_store_db < 03_dml/01_insert_data.sql`

3. Probar DML (updates/deletes)  
   - `mysql -u tu_usuario -p portfolio_store_db < 03_dml/02_updates_and_deletes.sql`

4. Consultas  
   - `mysql -u tu_usuario -p portfolio_store_db < 04_queries/01_selects_basicos.sql`  
   - `mysql -u tu_usuario -p portfolio_store_db < 04_queries/02_joins_groupby.sql`

5. Transacciones  
   - Revisa y ejecuta paso a paso los scripts en `05_transactions/` (usa Workbench o CLI).  
   - Decide `COMMIT` o `ROLLBACK` según stock y pruebas.

## Entregables clave
- **ERD Mermaid**: `01_erd/erd_tienda_online.md`
- **DDL**: `02_ddl/`
- **DML** + **Consultas**: `03_dml/`, `04_queries/`
- **Transacciones**: `05_transactions/`
- **Normalización**: `06_docs/normalization_notes.md`

## Notas
- Uso de **CHECK**, **ENUM**, **FK** con acciones (`CASCADE`, `RESTRICT`), e **índices**.
- Se garantiza integridad referencial y consistencia de stock con transacciones.


⌨️ con ❤️ por [Abraham Lillo](https://github.com/toffycaluga) 