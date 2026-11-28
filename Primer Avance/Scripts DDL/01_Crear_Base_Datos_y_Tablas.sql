create database almacen_db;
show databases;
use almacen_db;
create table Categorias (
id_categoria int not null auto_increment,
nombre varchar(100) not null, descripcion VARCHAR(255) default 
null, primary key (id_categoria)
)engine=innoDB default
charset=utf8mb4;

create table proveedores(
id_proveedor int not null auto_increment,
nombre VARCHAR(150) not null,
telefono VARCHAR(20),
correo VARCHAR(100),
direccion VARCHAR(255),
primary key (id_proveedor)
) engine=innodb default
charset=utf8mb4;

create table Usuarios(
id_usuario int not null auto_increment,
nombre_completo VARCHAR(150) not null,
correo VARCHAR(100) not null,
username VARCHAR(50) not null,
rol VARCHAR(50) not null,
activo boolean not null default true,
primary key (id_usuario)
) engine=innodb default
charset=utf8mb4;

create  table Productos(
id_producto INT not null auto_increment,
nombre VARCHAR(100) not null,
descripcion VARCHAR(255),
sku VARCHAR(50) not null,
precio_compra DECIMAL(10,2) not null 
CHECK (precio_compra   >0),
precio_venta DECIMAL(10,2) not null 
CHECK (precio_venta  >0),
stock_minimo Int not null,
activo BOOLEAN not null default true,
id_categoria Int not null,
id_proveedor int not null,
primary key (id_producto),
foreign key (id_categoria) references Categorias(id_categoria), foreign key (id_proveedor)
references
Proveedores(id_proveedor)
)engine=innodb default
CHARSET=utf8mb4;

create table MovimientosInventario(
id_movimiento INT NOT NULL AUTO_INCREMENT,
id_producto INT NOT NULL,
tipo_movimiento CHAR(1) NOT NULL
CHECK (tipo_movimiento IN ('E', 'S')),
cantidad INT NOT NULL
CHECK (cantidad > 0),
fecha_hora DATETIME NOT NULL,
observaciones VARCHAR(255),
id_usuario INT NOT NULL,
PRIMARY KEY (id_movimiento),
FOREIGN KEY (id_producto)
REFERENCES Productos(id_producto),
FOREIGN KEY (id_usuario)
REFERENCES Usuarios(id_usuario)
) ENGINE=InnoDB DEFAULT
CHARSET=utf8mb4;