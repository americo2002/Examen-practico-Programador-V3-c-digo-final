CREATE DATABASE IF NOT EXISTS TallerServicios;
USE TallerServicios;

-- Tabla Cliente
CREATE TABLE Cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    correo VARCHAR(100),
    direccion VARCHAR(150)
);

-- Tabla Marca
CREATE TABLE Marca (
    id_marca INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

-- Tabla Equipo
CREATE TABLE Equipo (
    id_equipo INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_marca INT NOT NULL,
    tipo_equipo ENUM('Laptop','Smartphone','PC','Impresora') NOT NULL,
    modelo VARCHAR(100),
    serie VARCHAR(100),
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (id_marca) REFERENCES Marca(id_marca)
);

-- Tabla Técnico
CREATE TABLE Tecnico (
    id_tecnico INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    especialidad VARCHAR(100),
    usuario VARCHAR(50) UNIQUE,
    contrasena VARCHAR(100)
);

-- Tabla Servicio
CREATE TABLE Servicio (
    id_servicio INT AUTO_INCREMENT PRIMARY KEY,
    id_equipo INT NOT NULL,
    id_tecnico INT NOT NULL,
    fecha_recepcion DATE NOT NULL,
    problema_reportado TEXT,
    diagnostico TEXT,
    solucion TEXT,
    estado ENUM('Recibido','Reparando','Finalizado','Entregado') DEFAULT 'Recibido',
    fecha_entrega DATE,
    FOREIGN KEY (id_equipo) REFERENCES Equipo(id_equipo),
    FOREIGN KEY (id_tecnico) REFERENCES Tecnico(id_tecnico)
);