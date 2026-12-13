USE Ventas_Tech_DB;

SELECT * FROM Ventas;

-- CONSULTA 1: RESUMEN EJECUTIVO  MENSUAL.

SELECT 
	MONTH(fecha_venta) AS Mes,
	SUM(cantidad * precio_unitario) AS Total_facturado,
	COUNT(*) AS cantidad_pedidos,
	AVG(cantidad * precio_unitario) AS Ticket_promedio
FROM Ventas
GROUP BY MONTH(fecha_venta);

--CONSULTA 2: RANKING DE PRODUCTOS.

SELECT TOP 5
	id_producto,
	SUM(cantidad) AS Unidades_vendidas,
	SUM(cantidad * precio_unitario) AS Total_facturado
FROM Ventas
GROUP BY id_producto
ORDER BY Total_facturado DESC;

--CONSULTA 3: CLIENTES RECURRENTES.

SELECT 
	id_cliente,
	COUNT(*) AS Cantidad_pedidos,
	SUM(cantidad*precio_unitario) AS Total_gastado
FROM Ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1;

--CONSULTA 4: PRODUCTOS POR ENCIMA/POR DEBAJO DEL PROMEDIO.

WITH productos AS (
	SELECT 
		id_producto AS ID_Producto,
		SUM(cantidad * precio_unitario) AS Totales_producto
	FROM Ventas
	GROUP BY id_producto		
)
SELECT 
	ID_Producto,
	Totales_producto,
	CASE
		WHEN Totales_producto > (SELECT AVG(Totales_producto) FROM productos) THEN 'Por encima'
		ELSE 'Por debajo'
	END AS Promedio_facturacion
FROM productos
ORDER BY ID_Producto;


-- ============================================================
-- BLOQUE DE CIERRE: HALLAZGOS DE NEGOCIO
-- ============================================================
/*
1. La facturación del mes analizado (marzo) se concentró en 10 pedidos con un ticket promedio de $644.40.
2. Los productos 1 y 3 lideran las ventas y se posicionan por encima del promedio general de facturación, 
   lo cual se asocia a su mayor precio unitario (Laptop y Monitor). En contraste, los productos 2, 4, 5 y 6 
   quedan por debajo del promedio pese al volumen de unidades (por ejemplo, Mouse inalámbrico con 13 unidades vendidas generó $364).
3. Los 5 clientes registraron más de una compra, lo que confirma una base activa y recurrente clave para estrategias de fidelización.
*/
