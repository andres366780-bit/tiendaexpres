-- tienda_express import SQL (trimmed)
-- Use this file to recreate the database 'tienda_express' in phpMyAdmin / MySQL.
CREATE DATABASE IF NOT EXISTS tienda_express;
USE tienda_express;

CREATE TABLE cliente (
  id_cliente int(11) NOT NULL AUTO_INCREMENT,
  nombre varchar(50) NOT NULL,
  apellidos varchar(50) NOT NULL,
  documento int(15),
  telefono int(15),
  direccion varchar(100),
  email varchar(50),
  PRIMARY KEY (id_cliente),
  UNIQUE KEY (documento),
  KEY idx_cliente_nombre (nombre),
  KEY idx_cliente_email (email),
  KEY idx_cliente_nombre_apellidos (nombre,apellidos)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE productos (
  id_producto int(11) NOT NULL AUTO_INCREMENT,
  nombre varchar(50) NOT NULL,
  descripcion varchar(100),
  precio decimal(10,2) NOT NULL,
  stock int(11) NOT NULL,
  PRIMARY KEY (id_producto),
  KEY idx_productos_nombre (nombre)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pedidos (
  id_pedido int(11) NOT NULL AUTO_INCREMENT,
  id_cliente int(11),
  id_producto int(11),
  cantidad int(11) NOT NULL,
  fecha date,
  PRIMARY KEY (id_pedido),
  KEY idx_pedido_fecha (fecha),
  KEY idx_pedidos_cliente_producto (id_cliente,id_producto)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pago (
  id_pedido int(11) NOT NULL AUTO_INCREMENT,
  fecha_pago date,
  id_producto int(11),
  cantidad int(11) NOT NULL,
  Detalles varchar(50),
  total decimal(10,0),
  tarjeta_credito int(11),
  PRIMARY KEY (id_pedido),
  KEY idx_pago_fecha (fecha_pago),
  KEY idx_pago_producto_fecha (id_producto, fecha_pago)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

/* You can add INSERT statements here or import the full SQL dump you provided. */
