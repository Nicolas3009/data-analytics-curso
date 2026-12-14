
# RetailPro - Proyecto Data Analytics

En este proyecto trabajé con SQL Server para analizar las ventas, los clientes y los productos de una empresa de tecnología.

## Archivos del proyecto

- `ventas_tech_db.sql`: creación de la base de datos, tablas y carga de registros del módulo 3.
- `m4_consultas_negocio.sql`: consultas de negocio y conclusiones del módulo 4.
- `m5_consultas_joins.sql`: consultas con JOINs y UNION ALL del módulo 5.

## Instrucciones de ejecución

1. Abrir SQL Server Management Studio y conectarse al servidor.
2. Ejecutar el archivo `ventas_tech_db.sql` en un entorno de pruebas. Este script crea la base Ventas_Tech_DB y vuelve a crear sus tablas, eliminando los datos anteriores.
3. Ejecutar el archivo `m4_consultas_negocio.sql`.
4. Ejecutar el archivo `m5_consultas_joins.sql`.

## Pre-entrega 5 - Consultas con JOINs

En esta pre-entrega realicé cuatro consultas para combinar la información de las distintas tablas y analizar los resultados.

### Consulta 1 - INNER JOIN

Combiné las tablas de ventas, clientes, productos y categorías para obtener información detallada de cada venta.

Resultado: 10 ventas por un total de $6444. La categoría Computación fue la que más facturó, con $4950.

### Consulta 2 - Clientes sin ventas

Utilicé LEFT JOIN para identificar clientes que nunca realizaron una compra.

Resultado: 0 clientes sin ventas. Los 5 clientes registrados realizaron al menos una compra, por lo que CRM no tiene clientes sin compras para contactar.

### Consulta 3 - Productos sin ventas

Utilicé LEFT JOIN para identificar productos que nunca se vendieron.

Resultado: 0 productos sin ventas. Los 6 productos del catálogo tienen movimiento, por lo que el área de producto no detectó artículos sin ventas.

### Consulta 4 - UNION ALL

Utilicé UNION ALL para consolidar las ventas de dos períodos y comparar su facturación.

- Primer período (01/03/2024 al 07/03/2024): $2990.
- Segundo período (08/03/2024 al 15/03/2024): $3454.
- Total facturado: $6444.

El segundo período facturó $464 más que el primero.
