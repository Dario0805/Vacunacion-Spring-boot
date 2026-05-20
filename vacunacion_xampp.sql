-- ═══════════════════════════════════════════════════════════════════════════
-- Script SQL Adaptado para MySQL / MariaDB (XAMPP)
-- Basado en el esquema de SQL Server proporcionado
-- ═══════════════════════════════════════════════════════════════════════════

-- Crear base de datos
CREATE DATABASE IF NOT EXISTS vacunacion_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE vacunacion_db;

-- Tabla: pacientes
CREATE TABLE IF NOT EXISTS pacientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    documento VARCHAR(20) NOT NULL UNIQUE,
    fecha_nacimiento DATE NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Tabla: vacunas
CREATE TABLE IF NOT EXISTS vacunas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    lote VARCHAR(50) NOT NULL,
    laboratorio VARCHAR(100) NOT NULL,
    fecha_vencimiento DATE NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Tabla: usuarios
CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    documento VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    rol VARCHAR(50) NOT NULL,
    especialidad VARCHAR(100) NULL,
    institucion VARCHAR(100) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ── Datos de Prueba (Basados en el dump) ──────────────────────────

-- Pacientes
INSERT IGNORE INTO pacientes (id, nombres, apellidos, documento, fecha_nacimiento) VALUES 
(1, 'Juan', 'Perez', '1234567890', '1985-06-15'),
(2, 'Maria', 'Gonzalez', '0987654321', '1990-03-22'),
(3, 'Carlos', 'Rodriguez', '2345678901', '1978-11-05'),
(4, 'Ana', 'Martinez', '3456789012', '1995-09-30'),
(5, 'Pedro', 'Sanchez', '4567890123', '1980-02-18');

-- Vacunas
INSERT IGNORE INTO vacunas (id, nombre, lote, laboratorio, fecha_vencimiento) VALUES 
(1, 'COVID-19 Pfizer', 'PF001', 'Pfizer', '2026-12-31'),
(2, 'COVID-19 Moderna', 'MD001', 'Moderna', '2026-10-15'),
(3, 'Influenza', 'IN001', 'Sanofi', '2025-08-22'),
(4, 'Hepatitis B', 'HB001', 'GSK', '2026-05-10'),
(5, 'Triple Viral SRP', 'TV001', 'Serum Institute', '2025-11-30');

-- Usuarios (Passwords: admin123, 123456, 123456)
-- Nota: En la app real se deben encriptar con BCrypt. El DataInitializer lo hará automáticamente.
INSERT IGNORE INTO usuarios (id, nombres, apellidos, documento, email, username, password, rol, institucion) VALUES 
(1, 'Admin', 'Sistema', '1000000000', 'admin@example.com', 'admin', 'admin123', 'ROLE_ADMIN', 'Hospital General'),
(2, 'Jonathan', 'Vargas', '1056798983', 'jonathan@example.com', 'lagarto', '123456', 'ROLE_USER', 'Hospital General');
