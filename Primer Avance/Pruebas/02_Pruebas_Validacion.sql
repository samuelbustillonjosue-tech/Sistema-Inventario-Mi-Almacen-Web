-- =====================================================
-- Pruebas de validación de la base de datos almacen_db
-- Responsable: José Morazán (Compañero 4)
-- Ejecutar DESPUÉS de los scripts DDL y DML
-- =====================================================
USE almacen_db;

-- 1. Verificar que existan las 5 tablas
SHOW TABLES;

-- 2. Conteo de registros por tabla
SELECT 'Categorias' AS tabla, COUNT(*) AS registros FROM Categorias
UNION ALL SELECT 'proveedores', COUNT(*) FROM proveedores
UNION ALL SELECT 'Usuarios', COUNT(*) FROM Usuarios
UNION ALL SELECT 'Productos', COUNT(*) FROM Productos
UNION ALL SELECT 'MovimientosInventario', COUNT(*) FROM MovimientosInventario;

-- 3. Verificar relaciones (producto con su categoría y proveedor)
SELECT p.sku, p.nombre, c.nombre AS categoria, pr.nombre AS proveedor
FROM Productos p
JOIN Categorias c ON p.id_categoria = c.id_categoria
JOIN proveedores pr ON p.id_proveedor = pr.id_proveedor;

-- 4. Stock calculado a partir de los movimientos (E suma, S resta)
SELECT p.nombre,
       SUM(CASE m.tipo_movimiento WHEN 'E' THEN m.cantidad ELSE -m.cantidad END) AS stock
FROM MovimientosInventario m
JOIN Productos p ON m.id_producto = p.id_producto
GROUP BY p.nombre;

-- 5. Pruebas de restricciones (CADA UNA DEBE DAR ERROR)
-- 5.1 Precio negativo -> CHECK precio_compra > 0
INSERT INTO Productos (nombre, sku, precio_compra, precio_venta, stock_minimo, id_categoria, id_proveedor)
VALUES ('Prueba', 'PRB001', -5, 10, 1, 1, 1);
-- 5.2 Tipo de movimiento inválido -> CHECK tipo_movimiento IN ('E','S')
INSERT INTO MovimientosInventario (id_producto, tipo_movimiento, cantidad, fecha_hora, id_usuario)
VALUES (1, 'X', 1, NOW(), 1);
-- 5.3 Cantidad en cero -> CHECK cantidad > 0
INSERT INTO MovimientosInventario (id_producto, tipo_movimiento, cantidad, fecha_hora, id_usuario)
VALUES (1, 'E', 0, NOW(), 1);
-- 5.4 Categoría inexistente -> FOREIGN KEY
INSERT INTO Productos (nombre, sku, precio_compra, precio_venta, stock_minimo, id_categoria, id_proveedor)
VALUES ('Prueba', 'PRB002', 5, 10, 1, 99, 1);
-- 5.5 Usuario inexistente -> FOREIGN KEY
INSERT INTO MovimientosInventario (id_producto, tipo_movimiento, cantidad, fecha_hora, id_usuario)
VALUES (1, 'E', 1, NOW(), 99);
