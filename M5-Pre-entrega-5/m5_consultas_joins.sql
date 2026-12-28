USE Ventas_Tech_DB;

--Consulta 1 — Vista base del proyecto (INNER JOIN):

SELECT 
    v.fecha_venta, 
    c.id_cliente, 
    c.nombre AS nombre_cliente, 
    c.ciudad, 
    p.nombre_producto, 
    k.nombre_categoria AS categoria, 
    v.cantidad, 
    v.precio_unitario, 
    (v.cantidad*v.precio_unitario) AS total_venta
FROM Ventas AS v
INNER JOIN Clientes AS c 
    ON v.id_cliente = c.id_cliente
INNER JOIN Productos AS p
    ON v.id_producto = p.id_producto
INNER JOIN Categorias AS k
    ON p.id_categoria = k.id_categoria;

-- Hallazgo: La vista consolida la información transaccional permitiendo analizar las ventas por geografía y categoría. Se observa que la mayor concentración
-- de facturación proviene de la categoría computación y las ciudades Córdoba, Buenos Aires, Rosario, Mendoza y Tucumán tienen dos registros de ventas.


--Consulta 2 — Clientes sin ventas (LEFT JOIN)
  
SELECT 
    c.id_cliente, 
    c.nombre AS nombre_cliente, 
    c.email, 
    c.fecha_registro,
    c.ciudad
FROM Clientes AS c
LEFT JOIN Ventas AS v
    ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;

-- Hallazgo: Se detectaron 2 clientes registrados (Julián Ortiz y Sofía Paz) que aún no realizaron su primera compra. 
-- Se sugiere al área de CRM activar una campaña de bienvenida o descuento en primera compra para convertirlos en compradores activos.


--Consulta 3 — Productos sin ventas (LEFT JOIN)

SELECT
    p.id_producto, p.nombre_producto, k.nombre_categoria, p.precio, p.stock 
FROM Productos AS p
INNER JOIN Categorias AS k
    ON p.id_categoria = k.id_categoria
LEFT JOIN Ventas AS v
    ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL;

-- Hallazgo: El producto 'Webcam HD' (categoría Accesorios) tiene stock disponible de 25 unidades pero 0 ventas registradas. 
-- Se recomienda revisar su precio de lista ($65.00), su visibilidad en catálogo o evaluar una promoción para evitar costos de almacenamiento por stock inmovilizado.


--Consulta 4 — Consolidado por período (UNION ALL)

SELECT 
    periodo, 
    COUNT(*) AS cantidad_ventas,
    SUM(total) AS total_facturado
FROM (
    SELECT 
        fecha_venta, 
        (cantidad*precio_unitario) AS total, 
        '1ra Semana de Marzo' AS periodo
    FROM Ventas 
    WHERE fecha_venta <= '2024-03-08'
    UNION ALL
    SELECT 
        fecha_venta, 
        cantidad * precio_unitario AS total, 
        '2da Semana de Marzo' AS periodo
    FROM Ventas 
    WHERE fecha_venta > '2024-03-08'
) AS ventas_consolidadas
GROUP BY periodo;

-- Hallazgo: Al comparar ambas semanas de marzo, la 1ra semana concentró el mayor volumen de facturación con un total de 
-- $3.230, mientras que la 2da semana obtuvo un total facturado de $3.214 pero mayor cantidad de ventas.