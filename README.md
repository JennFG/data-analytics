# data-analytics

## Módulo 4: Consultas SQL

### ¿Qué se hizo en esta etapa?
A partir de la base de datos de ventas (`Ventas_Tech_DB`), escribí consultas en SQL para responder preguntas clave sobre las ventas, los productos y los clientes.

---

### Consultas realizadas (`m4_consultas_negocio.sql`)

1. **Resumen del mes:** muestra el mes de venta, el dinero total recaudado, cuántos pedidos se hicieron y el gasto promedio por compra.
2. **Top 5 productos más vendidos:** lista los 5 productos que generaron más dinero y cuántas unidades se vendieron de cada uno.
3. **Clientes con más de una compra:** identifica a los clientes que volvieron a comprar (más de 1 pedido) y cuánto gastaron en total.
4. **Comparación contra el promedio:** calcula el total vendido por cada producto y le pone una etiqueta que dice si quedó "Por encima" o "Por debajo" del promedio general.

---

### Lo que nos muestran los datos

- **Ventas de marzo:** en el mes analizado hubo 10 pedidos en total, con un gasto promedio de $644.40 por compra.
- **Productos con mayores ingresos:** los productos 1 y 3 (Laptop y Monitor) son los que más dinero recaudaron porque tienen un precio más alto. Otros productos, como el Mouse inalámbrico, se vendieron en gran cantidad (13 unidades), pero al ser más baratos suman menos dinero en total.
- **Clientes que vuelven:** los 5 clientes registrados compraron más de una vez, lo que demuestra que ya conocen la tienda y tienen interés en seguir comprando.
 
 ---
 
# Pre-entrega 5: Consultas SQL con JOINs y UNION
Este script (`m5_consultas_joins.sql`) contiene:
- Vista base consolidada para el proyecto RetailPro con `INNER JOIN`.
- Detección de clientes sin compras mediante `LEFT JOIN`.
- Identificación de productos sin ventas mediante `LEFT JOIN`.
- Consolidación por períodos con `UNION ALL` y agregaciones.
- Hallazgos y conclusiones de negocio comentados para cada consulta.
