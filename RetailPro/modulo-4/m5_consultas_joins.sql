USE Ventas_Tech_DB;
GO

-- CONSULTA 1: VISTA BASE DEL PROYECTO (INNER JOIN)
-- Proposito: unir las ventas con los datos de
-- clientes, productos y categorias para Power BI.

SELECT
    v.id_venta,
    v.fecha_venta,
    c.id_cliente,
    c.nombre AS cliente,
    c.ciudad,
    p.nombre_producto AS producto,
    cat.nombre_categoria AS categoria,
    v.cantidad,
    v.precio_unitario,
    v.cantidad * v.precio_unitario AS total_venta
FROM ventas v
INNER JOIN clientes c
    ON v.id_cliente = c.id_cliente
INNER JOIN productos p
    ON v.id_producto = p.id_producto
INNER JOIN categorias cat
    ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta;

-- Hallazgo: Las 10 ventas registradas suman $6444.
-- Computacion fue la categoria que mas facturo, con $4950.


-- CONSULTA 2: CLIENTES SIN VENTAS (LEFT JOIN)
-- Proposito: identificar clientes registrados
-- que nunca realizaron compras para el area de CRM.

SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes c
LEFT JOIN ventas v
    ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;

-- Hallazgo: Se encontraron 0 clientes sin ventas de un total de 5.
-- CRM no necesita realizar acciones de primera compra para estos clientes.


-- CONSULTA 3: PRODUCTOS SIN VENTAS (LEFT JOIN)
-- Proposito: identificar productos del catalogo
-- que nunca se vendieron para el area de producto.

SELECT
    p.nombre_producto,
    c.nombre_categoria AS categoria,
    p.precio
FROM productos p
LEFT JOIN categorias c
    ON p.id_categoria = c.id_categoria
LEFT JOIN ventas v
    ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL;

-- Hallazgo: Se encontraron 0 productos sin ventas de un total de 6.
-- El area de producto no detecto articulos sin movimiento.


-- CONSULTA 4: CONSOLIDADO POR CANAL (UNION ALL)
-- Proposito: comparar la facturacion de dos
-- periodos utilizando UNION ALL.
-- Cada periodo se identifica mediante un canal literal.

SELECT
    canal,
    SUM(total) AS total_canal
FROM (
    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Primer periodo' AS canal
    FROM ventas
    WHERE fecha_venta BETWEEN '2024-03-01' AND '2024-03-07'

    UNION ALL

    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Segundo periodo' AS canal
    FROM ventas
    WHERE fecha_venta BETWEEN '2024-03-08' AND '2024-03-15'
) AS consolidado
GROUP BY canal
ORDER BY canal;

-- Hallazgo: El segundo periodo facturo $3454, superando al primero
-- por $464. En total, ambos periodos sumaron $6444.
