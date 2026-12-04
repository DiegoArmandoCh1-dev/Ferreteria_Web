CREATE DATABASE IF NOT EXISTS ferreteria_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ferreteria_db;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS detalle_ventas; DROP TABLE IF EXISTS ventas; DROP TABLE IF EXISTS productos; DROP TABLE IF EXISTS clientes; DROP TABLE IF EXISTS proveedores; DROP TABLE IF EXISTS categorias; DROP TABLE IF EXISTS usuarios;
SET FOREIGN_KEY_CHECKS=1;
CREATE TABLE usuarios(id INT AUTO_INCREMENT PRIMARY KEY,usuario VARCHAR(50) UNIQUE NOT NULL,password VARCHAR(255) NOT NULL,nombre VARCHAR(120) NOT NULL);
CREATE TABLE categorias(id INT AUTO_INCREMENT PRIMARY KEY,nombre VARCHAR(100) UNIQUE NOT NULL,descripcion VARCHAR(255));
CREATE TABLE proveedores(id INT AUTO_INCREMENT PRIMARY KEY,nombre VARCHAR(150) NOT NULL,contacto VARCHAR(120),telefono VARCHAR(30),email VARCHAR(120),direccion VARCHAR(200));
CREATE TABLE clientes(id INT AUTO_INCREMENT PRIMARY KEY,nombre VARCHAR(150) NOT NULL,ci VARCHAR(30),telefono VARCHAR(30),email VARCHAR(120),direccion VARCHAR(200));
CREATE TABLE productos(id INT AUTO_INCREMENT PRIMARY KEY,codigo VARCHAR(40) UNIQUE NOT NULL,nombre VARCHAR(150) NOT NULL,descripcion TEXT,categoria_id INT NULL,proveedor_id INT NULL,precio_compra DECIMAL(10,2) DEFAULT 0,precio_venta DECIMAL(10,2) DEFAULT 0,stock INT DEFAULT 0,stock_minimo INT DEFAULT 5,creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(categoria_id) REFERENCES categorias(id) ON DELETE RESTRICT,FOREIGN KEY(proveedor_id) REFERENCES proveedores(id) ON DELETE RESTRICT,INDEX(nombre));
CREATE TABLE ventas(id INT AUTO_INCREMENT PRIMARY KEY,cliente_id INT NULL,usuario_id INT NULL,fecha DATETIME DEFAULT CURRENT_TIMESTAMP,total DECIMAL(12,2) NOT NULL,FOREIGN KEY(cliente_id) REFERENCES clientes(id) ON DELETE SET NULL,FOREIGN KEY(usuario_id) REFERENCES usuarios(id) ON DELETE SET NULL);
CREATE TABLE detalle_ventas(id INT AUTO_INCREMENT PRIMARY KEY,venta_id INT NOT NULL,producto_id INT NOT NULL,cantidad INT NOT NULL,precio_unitario DECIMAL(10,2) NOT NULL,subtotal DECIMAL(12,2) NOT NULL,FOREIGN KEY(venta_id) REFERENCES ventas(id) ON DELETE CASCADE,FOREIGN KEY(producto_id) REFERENCES productos(id) ON DELETE RESTRICT);
-- Acceso admin / admin123
INSERT INTO usuarios(usuario,password,nombre) VALUES('admin','$2y$12$paIFvTkXY.a49Kjxf/3XJ.nvsXOsFngaT1HvKc9dRHwp3zk/KYyf6','Administrador');
INSERT INTO categorias(nombre,descripcion) VALUES('Herramientas','Herramientas manuales y eléctricas'),('Construcción','Materiales de construcción'),('Electricidad','Cables y accesorios eléctricos'),('Plomería','Tuberías y conexiones'),('Pinturas','Pinturas y accesorios'),('Tornillería','Clavos, tornillos y pernos');
INSERT INTO proveedores(nombre,contacto,telefono,email,direccion) VALUES('Distribuidora Central','Juan Pérez','70000001','ventas@example.com','La Paz'),('Importadora Norte','María López','70000002','norte@example.com','El Alto');
INSERT INTO clientes(nombre,ci,telefono,email,direccion) VALUES('Cliente de ejemplo','1234567','70000003','cliente@example.com','La Paz');
INSERT INTO productos(codigo,nombre,descripcion,categoria_id,proveedor_id,precio_compra,precio_venta,stock,stock_minimo) VALUES('HER-001','Martillo de acero','Martillo uso general',1,1,35,50,25,5),('HER-002','Destornillador plano','Destornillador mediano',1,1,8,15,40,8),('ELE-001','Cable eléctrico 2.5 mm','Precio por metro',3,2,3.5,5,100,20),('PLO-001','Tubo PVC 1/2 pulgada','Tubo PVC',4,2,12,18,30,5),('PIN-001','Pintura látex blanca','Galón',5,1,75,105,12,4),('TOR-001','Clavos 2 pulgadas','Por kilogramo',6,1,10,16,3,5);
