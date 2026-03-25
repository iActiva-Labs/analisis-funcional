-- Base de datos del portal de clientes
-- Ejecutar con sql.js o sqlite3 para crear portal.db

-- Tabla de clientes
CREATE TABLE clientes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(150) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    empresa VARCHAR(200),
    fecha_alta DATE NOT NULL,
    activo BOOLEAN DEFAULT 1,
    comercial VARCHAR(100)
);

-- Tabla de productos
CREATE TABLE productos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre VARCHAR(200) NOT NULL,
    categoria VARCHAR(100),
    precio DECIMAL(10,2) NOT NULL,
    activo BOOLEAN DEFAULT 1
);

-- Tabla de pedidos
CREATE TABLE pedidos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    cliente_id INTEGER NOT NULL,
    fecha DATE NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    estado VARCHAR(50) DEFAULT 'pendiente',
    facturado BOOLEAN DEFAULT 0,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

-- Tabla de detalle de pedidos
CREATE TABLE detalle_pedidos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    pedido_id INTEGER NOT NULL,
    producto_id INTEGER NOT NULL,
    cantidad INTEGER NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);

-- Productos
INSERT INTO productos (nombre, categoria, precio) VALUES
('Licencia Software Básica', 'Software', 299.00),
('Licencia Software Premium', 'Software', 599.00),
('Licencia Software Enterprise', 'Software', 1299.00),
('Soporte Técnico Mensual', 'Servicios', 150.00),
('Consultoría (hora)', 'Servicios', 95.00),
('Formación Online (sesión)', 'Formación', 200.00),
('Formación Presencial (día)', 'Formación', 800.00),
('Migración de Datos', 'Servicios', 450.00),
('Auditoría de Seguridad', 'Servicios', 1200.00),
('Hosting Anual', 'Infraestructura', 480.00);

-- Clientes
INSERT INTO clientes (nombre, apellidos, email, telefono, empresa, fecha_alta, activo, comercial) VALUES
('María', 'García López', 'maria.garcia@techsolutions.es', '+34 612 345 678', 'Tech Solutions S.L.', '2024-03-15', 1, 'Carlos Ruiz'),
('João', 'Silva Ferreira', 'joao.silva@lisboaport.pt', '+351 912 345 678', 'Lisboa Port Lda.', '2024-05-20', 1, 'Ana Moreno'),
('Pedro', 'Martínez Sánchez', 'pedro.martinez@globaldata.com', '+34 623 456 789', 'Global Data Corp.', '2024-01-10', 1, 'Carlos Ruiz'),
('Ana María', 'Fernández-Vega O''Brien', 'ana.fernandez@innovatech.es', '+34 634 567 890', 'InnovaTech S.A.', '2024-07-01', 1, 'Ana Moreno'),
('Luís', 'Gonçalves Pereira', 'luis.goncalves@portosys.pt', '+351 923 456 789', 'Porto Systems Lda.', '2024-09-12', 1, 'Ana Moreno'),
('Carmen', 'López Ruiz', 'carmen.lopez@dataserv.es', '+34 645 678 901', 'DataServ España S.L.', '2024-02-28', 1, 'Carlos Ruiz'),
('Francisco José', 'Delgado Muñoz', 'fj.delgado@cloudnet.es', '+34 656 789 012', 'CloudNet Solutions', '2024-04-15', 0, 'Laura Vidal'),
('Beatriz', 'Núñez de la Hoz', 'beatriz.nunez@quental.es', '+34 667 890 123', 'Quental', '2024-06-01', 1, 'Laura Vidal'),
('Miguel Ángel', 'Rodríguez Pérez', 'miguel.rodriguez@softwareone.es', '+34 678 901 234', 'SoftwareOne España', '2025-01-15', 1, 'Carlos Ruiz'),
('Inês', 'Rodrigues Almeida', 'ines.rodrigues@algarvesol.pt', '+351 934 567 890', 'Algarve Sol Lda.', '2025-02-01', 1, 'Ana Moreno'),
('Roberto', 'Sáenz de Miera', 'roberto.saenz@iberdata.es', '+34 689 012 345', 'IberData Consulting', '2024-08-20', 1, 'Laura Vidal'),
('Patricia', 'Gutiérrez Blanco', 'patricia.gutierrez@nexusit.es', '+34 690 123 456', 'Nexus IT', '2024-11-05', 1, 'Carlos Ruiz'),
('Manuel', 'Díaz-Cañedo Torres', 'manuel.diaz@appsmarket.es', '+34 601 234 567', 'AppsMarket S.L.', '2025-03-01', 1, 'Laura Vidal'),
('Sofía', 'Romero Gil', 'sofia.romero@datavision.es', NULL, 'DataVision Analytics', '2024-10-18', 0, 'Ana Moreno'),
('Nuno', 'Magalhães Costa', 'nuno.magalhaes@tecminho.pt', '+351 945 678 901', 'TecMinho Lda.', '2024-12-10', 1, 'Ana Moreno');

-- Pedidos
INSERT INTO pedidos (cliente_id, fecha, total, estado, facturado) VALUES
(1, '2024-06-15', 599.00, 'completado', 1),
(1, '2024-09-20', 150.00, 'completado', 1),
(1, '2025-01-10', 750.00, 'completado', 0),
(2, '2024-07-01', 1299.00, 'completado', 1),
(2, '2025-02-15', 450.00, 'pendiente', 0),
(3, '2024-03-20', 299.00, 'completado', 1),
(3, '2024-06-10', 150.00, 'completado', 1),
(3, '2024-09-15', 150.00, 'completado', 1),
(3, '2024-12-20', 150.00, 'completado', 0),
(4, '2024-08-01', 599.00, 'completado', 1),
(4, '2025-01-20', 200.00, 'completado', 0),
(5, '2024-10-15', 1299.00, 'completado', 1),
(6, '2024-04-10', 299.00, 'completado', 1),
(6, '2024-07-15', 95.00, 'completado', 1),
(6, '2024-10-20', 480.00, 'completado', 1),
(6, '2025-03-01', 150.00, 'pendiente', 0),
(8, '2024-08-15', 599.00, 'completado', 1),
(8, '2024-11-20', 800.00, 'completado', 0),
(9, '2025-02-01', 1299.00, 'completado', 0),
(9, '2025-03-15', 150.00, 'pendiente', 0),
(10, '2025-03-01', 299.00, 'pendiente', 0),
(11, '2024-09-25', 599.00, 'completado', 1),
(11, '2025-01-30', 1200.00, 'completado', 0),
(12, '2025-01-15', 599.00, 'completado', 0),
(15, '2025-01-20', 1299.00, 'completado', 1);

-- Detalle de pedidos
INSERT INTO detalle_pedidos (pedido_id, producto_id, cantidad, precio_unitario) VALUES
(1, 2, 1, 599.00),
(2, 4, 1, 150.00),
(3, 4, 1, 150.00),
(3, 2, 1, 599.00),
(4, 3, 1, 1299.00),
(5, 8, 1, 450.00),
(6, 1, 1, 299.00),
(7, 4, 1, 150.00),
(8, 4, 1, 150.00),
(9, 4, 1, 150.00),
(10, 2, 1, 599.00),
(11, 6, 1, 200.00),
(12, 3, 1, 1299.00),
(13, 1, 1, 299.00),
(14, 5, 1, 95.00),
(15, 10, 1, 480.00),
(16, 4, 1, 150.00),
(17, 2, 1, 599.00),
(18, 7, 1, 800.00),
(19, 3, 1, 1299.00),
(20, 4, 1, 150.00),
(21, 1, 1, 299.00),
(22, 2, 1, 599.00),
(23, 9, 1, 1200.00),
(24, 2, 1, 599.00),
(25, 3, 1, 1299.00);
