-- Eliminar la base de datos si ya existe
DROP DATABASE IF EXISTS Tienda;

-- Crear la base de datos
CREATE DATABASE Tienda;
USE Tienda;

-- ==========================
-- TABLA CLIENTES
-- ==========================
CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY,
    nombre_cliente VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL
);

-- ==========================
-- TABLA PRODUCTOS
-- ==========================
CREATE TABLE Productos (
    id_producto INT PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL
);

-- ==========================
-- TABLA VENTAS
-- ==========================
CREATE TABLE Ventas (
    id_venta INT PRIMARY KEY,
    fecha DATE NOT NULL,
    id_cliente INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);

-- ==========================
-- TABLA DETALLE_VENTA
-- ==========================
CREATE TABLE Detalle_Venta (
    id_venta INT,
    id_producto INT,
    cantidad INT NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_venta, id_producto),
    FOREIGN KEY (id_venta) REFERENCES Ventas(id_venta),
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);

-- ==========================
-- INSERTAR CLIENTES
-- ==========================
INSERT INTO Clientes (id_cliente, nombre_cliente, telefono)
VALUES
(1,'Juan Pérez','3001234567'),
(2,'María López','3109876543');

-- ==========================
-- INSERTAR PRODUCTOS
-- ==========================
INSERT INTO Productos (id_producto, nombre_producto, precio)
VALUES
(1,'Mouse Gamer',80000),
(2,'Teclado Mecánico',150000),
(3,'Monitor 24 Pulgadas',700000);

-- ==========================
-- INSERTAR VENTAS
-- ==========================
INSERT INTO Ventas (id_venta, fecha, id_cliente)
VALUES
(1,'2026-08-01',1),
(2,'2026-08-01',2),
(3,'2026-08-02',1);

-- ==========================
-- INSERTAR DETALLE DE VENTA
-- ==========================
INSERT INTO Detalle_Venta (id_venta, id_producto, cantidad, total)
VALUES
(1,1,2,160000),
(2,2,1,150000),
(3,3,1,700000);

-- ==========================
-- CONSULTA FINAL
-- ==========================
SELECT
    v.id_venta,
    v.fecha,
    c.nombre_cliente,
    c.telefono,
    p.nombre_producto,
    p.precio,
    d.cantidad,
    d.total
FROM Ventas AS v
INNER JOIN Clientes AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN Detalle_Venta AS d
    ON v.id_venta = d.id_venta
INNER JOIN Productos AS p
    ON d.id_producto = p.id_producto;