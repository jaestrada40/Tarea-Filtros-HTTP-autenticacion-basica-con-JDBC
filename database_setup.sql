CREATE DATABASE shoplite;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('ADMIN', 'USER')),
    active BOOLEAN NOT NULL DEFAULT true
);

-- Crear tabla de productos
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock INTEGER NOT NULL CHECK (stock >= 0)
);

-- Insertar usuarios de prueba
INSERT INTO users (username, password, role, active) VALUES
('admin', 'admin123', 'ADMIN', true),
('user1', 'user123', 'USER', true),
('user2', 'user123', 'USER', false);

-- Insertar productos de ejemplo
INSERT INTO products (name, price, stock) VALUES
('Smartphone Samsung Galaxy', 699.99, 20),
('Tablet Apple iPad Air', 499.99, 15),
('Cámara Canon EOS Rebel', 549.99, 10),
('Impresora HP LaserJet', 129.99, 25),
('Altavoces Bose SoundLink', 199.99, 30),
('Router TP-Link Archer', 79.99, 40),
('Disco Duro Externo 1TB', 59.99, 50),
('Webcam Logitech C920', 89.99, 35),
('Proyector Epson Home Cinema', 399.99, 12),
('Micrófono Shure SM58', 99.99, 20),
('Televisor LG 4K 55"', 799.99, 18),
('Consola PlayStation 5', 499.99, 10),
('Xbox Series X', 499.99, 10),
('Silla Gaming DXRacer', 299.99, 15),
('Mousepad Grande RGB', 19.99, 60),
('Tarjeta Gráfica NVIDIA RTX 3080', 699.99, 8),
('SSD Samsung 1TB', 129.99, 30),
('Hub USB 7 Puertos', 29.99, 45),
('Cargador Portátil 20W', 39.99, 50),
('Funda Laptop 15"', 24.99, 40);

