use almacen_db;

INSERT INTO Categorias (nombre, descripcion)
VALUES
('Limpieza', 'Productos de limpieza'),
('Alimentos', 'Productos alimenticios'),
('Electrónica', 'Productos electrónicos');

INSERT INTO proveedores (nombre, telefono, correo, direccion)
VALUES
('Distribuidora la Económica', '2234-5678', 'ventas@economica.com', 'Tegucigalpa'),
('Comercial El Ahorro', '2245-6789', 'contacto@elahorro.com', 'Comayagüela'),
('Tecnología Digital', '2256-7890', 'ventas@tecnologiadigital.com', 'Tegucigalpa');

INSERT INTO Usuarios (nombre_completo, correo, username, rol, activo)
VALUES
('Carlos Mendoza', 'carlos@almacen.com', 'cmendoza', 'Administrador', TRUE),
('Ana López', 'ana@almacen.com', 'alopez', 'Vendedor', TRUE),
('Pedro Flores', 'pedro@almacen.com', 'pflores', 'Vendedor', TRUE);

INSERT INTO Productos (nombre, descripcion, sku, precio_compra, precio_venta,
 stock_minimo, activo, id_categoria, id_proveedor)
VALUES
('Detergente líquido', 'Detergente para ropa', 'LIM001', 80.00, 100.00, 5, TRUE, 1, 1),
('Cloro', 'Cloro para limpieza', 'LIM002', 30.00, 40.00,5, TRUE, 1, 1),
('Jabón para lavar', 'Jabón para lavar ropa', 'LIM003', 25.00, 35.00,5,TRUE,1,2);

INSERT INTO Productos (nombre, descripcion, sku, precio_compra, precio_venta,
stock_minimo, activo, id_categoria, id_proveedor)
VALUES
('Arroz', 'Arroz blanco', 'ALI001', 35.00, 45.00,5, TRUE, 2, 2),
('Frijoles', 'Frijoles rojos', 'ALI002', 40.00, 50.00,5, TRUE, 2, 2),
('Aceite vegetal', 'Aceite vegetal para cocinar', 'ALI003',55.00, 70.00,5, TRUE, 2, 1);

INSERT INTO Productos (nombre, descripcion, sku, precio_compra, precio_venta,
stock_minimo, activo, id_categoria, id_proveedor)
VALUES
('Mouse USB', 'Mouse USB para computadora', 'ELE001', 120.00, 160.00, 5, TRUE, 3, 3),
('Teclado', 'Teclado para computadora', 'ELE002', 180.00, 230.00, 5, TRUE, 3, 3),
('Audífonos', 'Audífonos para computadora', 'ELE003', 100.00, 140.00, 5, TRUE, 3, 3);

INSERT INTO MovimientosInventario (id_producto, tipo_movimiento, cantidad, fecha_hora,
 observaciones, id_usuario)
VALUES
(1, 'E',20,NOW(), 'Compra a proveedor', 1),
(2, 'E',15,NOW(), 'Compra a proveedor', 1),
(3, 'E',12,NOW(), 'Compra a proveedor', 2),
(4, 'E',30,NOW(), 'Compra a proveedor', 1),
(5, 'E',25,NOW(), 'Compra a proveedor', 2),
(6, 'E',20,NOW(), 'Compra a proveedor', 1),
(7, 'E',10,NOW(), 'Compra a proveedor', 3),
(8, 'E',10,NOW(), 'Compra a proveedor', 3),
(9, 'E',10,NOW(), 'Compra a proveedor', 3);

INSERT INTO MovimientosInventario (id_producto, tipo_movimiento,
cantidad, fecha_hora, observaciones, id_usuario)
VALUES
(1, 'S',2,NOW(), 'Venta mostrador',2),
(4, 'S',3,NOW(), 'Venta mostrador',2),
(7, 'S',1,NOW(), 'Venta mostrador',3);


