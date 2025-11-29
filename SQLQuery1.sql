-- ============================================
-- SISTEMA POS CAFETERÍA - BASE DE DATOS COMPLETA
-- ============================================

USE master;
GO

-- Eliminar la base de datos si existe
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'POS_CAFETERIA')
BEGIN
    ALTER DATABASE POS_CAFETERIA SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE POS_CAFETERIA;
END
GO

-- Crear la base de datos
CREATE DATABASE POS_CAFETERIA;
GO

USE POS_CAFETERIA;
GO

-- ============================================
-- CREACIÓN DE TABLAS
-- ============================================

-- Tabla Categoria
CREATE TABLE Categoria (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(50) NOT NULL,
    Descripcion VARCHAR(100) NOT NULL
);
GO

-- Tabla Producto
CREATE TABLE Producto (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100) NOT NULL,
    Precio DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL,
    Estado BIT NOT NULL DEFAULT 1,
    Id_Categoria INT NOT NULL,
    CONSTRAINT FK_Categoria_Producto FOREIGN KEY (Id_Categoria) REFERENCES Categoria(Id)
);
GO

-- Tabla Cliente
CREATE TABLE Cliente (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(50) NOT NULL,
    Dui VARCHAR(50) NOT NULL,
    Telefono VARCHAR(50) NOT NULL,
    Correo VARCHAR(100) NOT NULL,
    Estado BIT NOT NULL DEFAULT 1
);
GO

-- Tabla TipoPago
CREATE TABLE TipoPago (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(50) NOT NULL
);
GO

-- Tabla Venta
CREATE TABLE Venta (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Fecha DATETIME NOT NULL,
    MontoTotal DECIMAL(10,2) NOT NULL,
    Id_TipoPago INT NOT NULL,
    Id_Cliente INT NOT NULL,
    CONSTRAINT FK_TipoPago_Venta FOREIGN KEY (Id_TipoPago) REFERENCES TipoPago(Id),
    CONSTRAINT FK_Cliente_Venta FOREIGN KEY (Id_Cliente) REFERENCES Cliente(Id)
);
GO

-- Tabla DetalleVenta
CREATE TABLE DetalleVenta (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Cantidad INT NOT NULL,
    PrecioUnitario DECIMAL(10,2) NOT NULL,
    SubTotal DECIMAL(10,2) NOT NULL,
    Id_Venta INT NOT NULL,
    Id_Producto INT NOT NULL,
    CONSTRAINT FK_Ventas_DetalleVenta FOREIGN KEY (Id_Venta) REFERENCES Venta(Id),
    CONSTRAINT FK_Producto_DetalleVenta FOREIGN KEY (Id_Producto) REFERENCES Producto(Id)
);
GO

-- Tabla Usuario
CREATE TABLE Usuario (
    Id INT PRIMARY KEY IDENTITY(1,1),
    UserName VARCHAR(50) NOT NULL,
    Clave VARCHAR(50) NOT NULL,
    Rol VARCHAR(50) NOT NULL,
    Estado BIT NOT NULL DEFAULT 1
);
GO

-- ============================================
-- POBLACIÓN DE DATOS
-- ============================================

-- Insertar Categorías
INSERT INTO Categoria (Nombre, Descripcion) VALUES
('Bebidas Calientes', 'Cafés, tés y otras bebidas calientes'),
('Bebidas Frías', 'Refrescos, jugos y bebidas heladas'),
('Repostería', 'Pasteles, tartas y postres dulces'),
('Sandwiches', 'Opciones de comida salada'),
('Snacks', 'Bocadillos y complementos ligeros'),
('Desayunos', 'Opciones de desayuno completo'),
('Especialidades', 'Productos especiales de la casa');
GO

-- Insertar Productos
INSERT INTO Producto (Nombre, Precio, Stock, Estado, Id_Categoria) VALUES
-- Bebidas Calientes
('Espresso', 2.00, 100, 1, 1),
('Espresso Doble', 2.50, 50, 1, 1),
('Cappuccino', 3.25, 75, 1, 1),
('Latte', 3.50, 80, 1, 1),
('Americano', 2.75, 90, 1, 1),
('Mocha', 4.00, 60, 1, 1),
('Té Verde', 2.25, 70, 1, 1),
('Té Negro', 2.25, 70, 1, 1),
('Chocolate Caliente', 3.00, 65, 1, 1),
-- Bebidas Frías
('Café Helado', 3.75, 85, 1, 2),
('Smoothie de Fresa', 3.75, 40, 1, 2),
('Smoothie de Mango', 3.75, 45, 1, 2),
('Frappuccino', 4.25, 55, 1, 2),
('Jugo Natural Naranja', 2.50, 50, 1, 2),
('Limonada', 2.00, 60, 1, 2),
('Agua Embotellada', 1.00, 200, 1, 2),
-- Repostería
('Cheesecake de Limón', 4.00, 25, 1, 3),
('Brownie de Chocolate', 3.50, 35, 1, 3),
('Galleta de Chispas de Chocolate', 1.50, 60, 1, 3),
('Croissant Simple', 2.50, 40, 1, 3),
('Croissant de Almendra', 3.00, 30, 1, 3),
('Muffin de Arándanos', 2.75, 45, 1, 3),
('Pie de Manzana', 3.50, 20, 1, 3),
('Donut Glaseada', 1.75, 50, 1, 3),
-- Sandwiches
('Sándwich de Pavo y Queso', 5.50, 30, 1, 4),
('Sándwich de Jamón', 5.00, 35, 1, 4),
('Sándwich Vegetariano', 4.75, 25, 1, 4),
('Club Sandwich', 6.50, 20, 1, 4),
('Bagel con Salmón', 6.00, 15, 1, 4),
-- Snacks
('Papas Fritas', 2.50, 80, 1, 5),
('Nachos con Queso', 3.50, 50, 1, 5),
('Pretzel', 2.00, 60, 1, 5),
('Mix de Frutos Secos', 3.00, 40, 1, 5),
-- Desayunos
('Desayuno Americano', 7.50, 20, 1, 6),
('Tostadas Francesas', 5.00, 25, 1, 6),
('Omelette', 6.00, 20, 1, 6),
('Pancakes', 5.50, 30, 1, 6),
-- Especialidades
('Café Especial de la Casa', 4.50, 30, 1, 7),
('Pastel del Día', 4.00, 15, 1, 7),
('Combo Desayuno + Café', 8.00, 25, 1, 7);
GO

-- Insertar Clientes
INSERT INTO Cliente (Nombre, Dui, Telefono, Correo, Estado) VALUES
('Ana María López', '01234567-8', '7700-1122', 'ana.lopez@ejemplo.com', 1),
('Carlos Javier Pérez', '09876543-2', '7700-3344', 'carlos.perez@ejemplo.com', 1),
('Elena Patricia García', '11223344-5', '7700-5566', 'elena.garcia@ejemplo.com', 1),
('Francisco José Martínez', '55667788-9', '7700-7788', 'francisco.m@ejemplo.com', 1),
('Gabriela Fernanda Ramos', '99887766-0', '7700-9900', 'gabriela.r@ejemplo.com', 1),
('Héctor Manuel Torres', '12345678-9', '7701-2233', 'hector.torres@ejemplo.com', 1),
('Isabel Cristina Flores', '98765432-1', '7702-3344', 'isabel.flores@ejemplo.com', 1),
('Jorge Luis Mendoza', '11112222-3', '7703-4455', 'jorge.mendoza@ejemplo.com', 1),
('Karen Elizabeth Soto', '33334444-5', '7704-5566', 'karen.soto@ejemplo.com', 1),
('Luis Alberto Castro', '55556666-7', '7705-6677', 'luis.castro@ejemplo.com', 1),
('María del Carmen Ruiz', '77778888-9', '7706-7788', 'maria.ruiz@ejemplo.com', 1),
('Nelson Ricardo Vega', '99990000-1', '7707-8899', 'nelson.vega@ejemplo.com', 1),
('Olga Beatriz Morales', '22223333-4', '7708-9900', 'olga.morales@ejemplo.com', 1),
('Pedro Antonio Herrera', '44445555-6', '7709-0011', 'pedro.herrera@ejemplo.com', 1),
('Rosa María Delgado', '66667777-8', '7710-1122', 'rosa.delgado@ejemplo.com', 1);
GO

-- Insertar Tipos de Pago
INSERT INTO TipoPago (Nombre) VALUES
('Efectivo'),
('Tarjeta de Crédito'),
('Tarjeta de Débito'),
('Transferencia'),
('Vale/Cupón'),
('Pago Móvil'),
('Bitcoin');
GO

-- Insertar Usuarios
INSERT INTO Usuario (UserName, Clave, Rol, Estado) VALUES
('admin', 'admin123', 'Administrador', 1),
('gerente', 'gerente123', 'Gerente', 1),
('cajero1', 'cajero123', 'Cajero', 1),
('cajero2', 'cajero456', 'Cajero', 1),
('supervisor', 'super123', 'Gerente', 1),
('invitado', 'invitado123', 'Cajero', 0);
GO

-- Insertar Ventas de Ejemplo
DECLARE @FechaActual DATETIME = GETDATE();

INSERT INTO Venta (Fecha, MontoTotal, Id_TipoPago, Id_Cliente) VALUES
(@FechaActual, 10.50, 1, 1),
(DATEADD(HOUR, -1, @FechaActual), 15.75, 2, 2),
(DATEADD(HOUR, -2, @FechaActual), 8.25, 1, 3),
(DATEADD(DAY, -1, @FechaActual), 22.50, 3, 4),
(DATEADD(DAY, -1, @FechaActual), 18.00, 2, 5),
(DATEADD(DAY, -2, @FechaActual), 12.75, 1, 6),
(DATEADD(DAY, -2, @FechaActual), 25.00, 4, 7),
(DATEADD(DAY, -3, @FechaActual), 9.50, 1, 8),
(DATEADD(DAY, -3, @FechaActual), 31.25, 2, 9),
(DATEADD(DAY, -4, @FechaActual), 14.00, 1, 10);
GO

-- Insertar Detalles de Ventas
-- Venta 1
INSERT INTO DetalleVenta (Cantidad, PrecioUnitario, SubTotal, Id_Venta, Id_Producto) VALUES
(2, 2.50, 5.00, 1, 2),
(1, 5.50, 5.50, 1, 25);
GO

-- Venta 2
INSERT INTO DetalleVenta (Cantidad, PrecioUnitario, SubTotal, Id_Venta, Id_Producto) VALUES
(1, 3.75, 3.75, 2, 11),
(2, 4.00, 8.00, 2, 17),
(1, 4.00, 4.00, 2, 38);
GO

-- Venta 3
INSERT INTO DetalleVenta (Cantidad, PrecioUnitario, SubTotal, Id_Venta, Id_Producto) VALUES
(1, 3.25, 3.25, 3, 3),
(1, 5.00, 5.00, 3, 26);
GO

-- Venta 4
INSERT INTO DetalleVenta (Cantidad, PrecioUnitario, SubTotal, Id_Venta, Id_Producto) VALUES
(3, 2.50, 7.50, 4, 30),
(2, 2.75, 5.50, 4, 22),
(3, 3.00, 9.00, 4, 33);
GO

-- Venta 5
INSERT INTO DetalleVenta (Cantidad, PrecioUnitario, SubTotal, Id_Venta, Id_Producto) VALUES
(2, 4.00, 8.00, 5, 6),
(1, 6.50, 6.50, 5, 28),
(1, 3.50, 3.50, 5, 18);
GO

-- Venta 6
INSERT INTO DetalleVenta (Cantidad, PrecioUnitario, SubTotal, Id_Venta, Id_Producto) VALUES
(1, 7.50, 7.50, 6, 35),
(1, 5.25, 5.25, 6, 34);
GO

-- Venta 7
INSERT INTO DetalleVenta (Cantidad, PrecioUnitario, SubTotal, Id_Venta, Id_Producto) VALUES
(1, 8.00, 8.00, 7, 39),
(2, 3.50, 7.00, 7, 18),
(4, 2.50, 10.00, 7, 30);
GO

-- Venta 8
INSERT INTO DetalleVenta (Cantidad, PrecioUnitario, SubTotal, Id_Venta, Id_Producto) VALUES
(2, 2.75, 5.50, 8, 5),
(1, 4.00, 4.00, 8, 17);
GO

-- Venta 9
INSERT INTO DetalleVenta (Cantidad, PrecioUnitario, SubTotal, Id_Venta, Id_Producto) VALUES
(1, 6.00, 6.00, 9, 29),
(2, 4.25, 8.50, 9, 13),
(1, 4.50, 4.50, 9, 37),
(4, 3.00, 12.00, 9, 33);
GO

-- Venta 10
INSERT INTO DetalleVenta (Cantidad, PrecioUnitario, SubTotal, Id_Venta, Id_Producto) VALUES
(1, 5.50, 5.50, 10, 36),
(2, 3.50, 7.00, 10, 4),
(1, 1.50, 1.50, 10, 19);
GO

-- ============================================
-- VISTAS ÚTILES
-- ============================================

-- Vista de Productos con Categoría
CREATE VIEW vw_ProductosConCategoria AS
SELECT 
    p.Id,
    p.Nombre AS Producto,
    p.Precio,
    p.Stock,
    CASE WHEN p.Estado = 1 THEN 'Activo' ELSE 'Inactivo' END AS Estado,
    c.Nombre AS Categoria
FROM Producto p
INNER JOIN Categoria c ON p.Id_Categoria = c.Id;
GO

-- Vista de Ventas Completas
CREATE VIEW vw_VentasCompletas AS
SELECT 
    v.Id AS IdVenta,
    v.Fecha,
    c.Nombre AS Cliente,
    c.Dui,
    c.Telefono,
    tp.Nombre AS TipoPago,
    v.MontoTotal
FROM Venta v
INNER JOIN Cliente c ON v.Id_Cliente = c.Id
INNER JOIN TipoPago tp ON v.Id_TipoPago = tp.Id;
GO

-- Vista de Detalle de Ventas
CREATE VIEW vw_DetalleVentas AS
SELECT 
    dv.Id,
    dv.Id_Venta,
    v.Fecha,
    p.Nombre AS Producto,
    dv.Cantidad,
    dv.PrecioUnitario,
    dv.SubTotal,
    c.Nombre AS Cliente
FROM DetalleVenta dv
INNER JOIN Venta v ON dv.Id_Venta = v.Id
INNER JOIN Producto p ON dv.Id_Producto = p.Id
INNER JOIN Cliente c ON v.Id_Cliente = c.Id;
GO

-- ============================================
-- PROCEDIMIENTOS ALMACENADOS
-- ============================================

-- SP para Realizar Venta
CREATE PROCEDURE sp_RealizarVenta
    @Fecha DATETIME,
    @MontoTotal DECIMAL(10,2),
    @IdTipoPago INT,
    @IdCliente INT,
    @IdVenta INT OUTPUT
AS
BEGIN
    INSERT INTO Venta (Fecha, MontoTotal, Id_TipoPago, Id_Cliente)
    VALUES (@Fecha, @MontoTotal, @IdTipoPago, @IdCliente);
    
    SET @IdVenta = SCOPE_IDENTITY();
END;
GO

-- SP para Agregar Detalle de Venta
CREATE PROCEDURE sp_AgregarDetalleVenta
    @Cantidad INT,
    @PrecioUnitario DECIMAL(10,2),
    @SubTotal DECIMAL(10,2),
    @IdVenta INT,
    @IdProducto INT
AS
BEGIN
    INSERT INTO DetalleVenta (Cantidad, PrecioUnitario, SubTotal, Id_Venta, Id_Producto)
    VALUES (@Cantidad, @PrecioUnitario, @SubTotal, @IdVenta, @IdProducto);
    
    UPDATE Producto 
    SET Stock = Stock - @Cantidad 
    WHERE Id = @IdProducto;
END;
GO

-- SP para Obtener Productos Activos
CREATE PROCEDURE sp_ObtenerProductosActivos
AS
BEGIN
    SELECT 
        p.Id,
        p.Nombre,
        p.Precio,
        p.Stock,
        c.Nombre AS Categoria
    FROM Producto p
    INNER JOIN Categoria c ON p.Id_Categoria = c.Id
    WHERE p.Estado = 1 AND p.Stock > 0
    ORDER BY c.Nombre, p.Nombre;
END;
GO

-- SP para Obtener Ventas por Fecha
CREATE PROCEDURE sp_ObtenerVentasPorFecha
    @FechaInicio DATETIME,
    @FechaFin DATETIME
AS
BEGIN
    SELECT 
        v.Id,
        v.Fecha,
        c.Nombre AS Cliente,
        tp.Nombre AS TipoPago,
        v.MontoTotal
    FROM Venta v
    INNER JOIN Cliente c ON v.Id_Cliente = c.Id
    INNER JOIN TipoPago tp ON v.Id_TipoPago = tp.Id
    WHERE v.Fecha BETWEEN @FechaInicio AND @FechaFin
    ORDER BY v.Fecha DESC;
END;
GO

-- SP para Obtener Detalle de una Venta
CREATE PROCEDURE sp_ObtenerDetalleVenta
    @IdVenta INT
AS
BEGIN
    SELECT 
        p.Nombre AS Producto,
        dv.Cantidad,
        dv.PrecioUnitario,
        dv.SubTotal
    FROM DetalleVenta dv
    INNER JOIN Producto p ON dv.Id_Producto = p.Id
    WHERE dv.Id_Venta = @IdVenta;
END;
GO

-- SP para Actualizar Stock
CREATE PROCEDURE sp_ActualizarStock
    @IdProducto INT,
    @NuevoStock INT
AS
BEGIN
    UPDATE Producto 
    SET Stock = @NuevoStock 
    WHERE Id = @IdProducto;
END;
GO

-- ============================================
-- FUNCIONES ÚTILES
-- ============================================

-- Función para Obtener Total de Ventas del Día
CREATE FUNCTION fn_TotalVentasDelDia()
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @Total DECIMAL(10,2);
    DECLARE @FechaHoy DATE = CAST(GETDATE() AS DATE);
    
    SELECT @Total = ISNULL(SUM(MontoTotal), 0)
    FROM Venta
    WHERE CAST(Fecha AS DATE) = @FechaHoy;
    
    RETURN @Total;
END;
GO

-- Función para Obtener Stock de un Producto
CREATE FUNCTION fn_ObtenerStock(@IdProducto INT)
RETURNS INT
AS
BEGIN
    DECLARE @Stock INT;
    
    SELECT @Stock = Stock
    FROM Producto
    WHERE Id = @IdProducto;
    
    RETURN ISNULL(@Stock, 0);
END;
GO

-- ============================================
-- TRIGGERS
-- ============================================

-- Trigger para Verificar Stock antes de Venta
CREATE TRIGGER trg_VerificarStock
ON DetalleVenta
INSTEAD OF INSERT
AS
BEGIN
    DECLARE @IdProducto INT, @Cantidad INT, @StockActual INT;
    
    SELECT @IdProducto = Id_Producto, @Cantidad = Cantidad
    FROM inserted;
    
    SELECT @StockActual = Stock
    FROM Producto
    WHERE Id = @IdProducto;
    
    IF @StockActual >= @Cantidad
    BEGIN
        INSERT INTO DetalleVenta (Cantidad, PrecioUnitario, SubTotal, Id_Venta, Id_Producto)
        SELECT Cantidad, PrecioUnitario, SubTotal, Id_Venta, Id_Producto
        FROM inserted;
        
        UPDATE Producto
        SET Stock = Stock - @Cantidad
        WHERE Id = @IdProducto;
    END
    ELSE
    BEGIN
        RAISERROR('Stock insuficiente para realizar la venta', 16, 1);
        ROLLBACK TRANSACTION;
    END
END;
GO

-- ============================================
-- ÍNDICES PARA MEJOR RENDIMIENTO
-- ============================================

CREATE INDEX idx_Producto_Estado ON Producto(Estado);
CREATE INDEX idx_Producto_Categoria ON Producto(Id_Categoria);
CREATE INDEX idx_Venta_Fecha ON Venta(Fecha);
CREATE INDEX idx_Venta_Cliente ON Venta(Id_Cliente);
CREATE INDEX idx_DetalleVenta_Venta ON DetalleVenta(Id_Venta);
CREATE INDEX idx_Cliente_Estado ON Cliente(Estado);
GO

-- ============================================
-- CONSULTAS DE VERIFICACIÓN
-- ============================================

PRINT '================================================';
PRINT 'BASE DE DATOS CREADA EXITOSAMENTE';
PRINT '================================================';
PRINT '';
PRINT 'USUARIOS DISPONIBLES:';
PRINT '================================================';
GO

SELECT UserName AS Usuario, Clave AS Contraseña, Rol 
FROM Usuario 
WHERE Estado = 1;
GO

PRINT '';
PRINT '================================================';
PRINT 'RESUMEN DE DATOS INSERTADOS:';
PRINT '================================================';
GO

SELECT 
    'Categorías' AS Tabla, 
    COUNT(*) AS Cantidad 
FROM Categoria
UNION ALL
SELECT 'Productos', COUNT(*) FROM Producto
UNION ALL
SELECT 'Clientes', COUNT(*) FROM Cliente
UNION ALL
SELECT 'Usuarios', COUNT(*) FROM Usuario
UNION ALL
SELECT 'Tipos de Pago', COUNT(*) FROM TipoPago
UNION ALL
SELECT 'Ventas', COUNT(*) FROM Venta
UNION ALL
SELECT 'Detalles de Venta', COUNT(*) FROM DetalleVenta;
GO

PRINT '';
PRINT '================================================';
PRINT 'BASE DE DATOS LISTA PARA USAR';
PRINT '================================================';
GO

SELECT * FROM Categoria;
GO

SELECT * FROM Producto;
GO

SELECT * FROM Cliente;
GO

SELECT * FROM TipoPago;
GO

SELECT * FROM Usuario;
GO

SELECT * FROM Venta;
GO

SELECT * FROM DetalleVenta;
GO