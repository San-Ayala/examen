CREATE DATABASE IF NOT EXISTS stoktech;
USE stoktech;

CREATE TABLE roles (
    idRol INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion VARCHAR(150),
    estado BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE usuarios (
    idUsuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    documento VARCHAR(20) NOT NULL UNIQUE,
    correo VARCHAR(150) NOT NULL UNIQUE,
    contrasena VARCHAR(255) NOT NULL,
    estado BOOLEAN NOT NULL DEFAULT TRUE,
    idRol INT NOT NULL,
    FOREIGN KEY (idRol) REFERENCES roles(idRol)
);

CREATE TABLE categorias (
    idCategoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(255),
    estado BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE ubicaciones (
    idUbicacion INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    descripcion VARCHAR(255),
    estado BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE inventario (
    idInventario INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(30) NOT NULL UNIQUE,
    nombre VARCHAR(150) NOT NULL,
    descripcion VARCHAR(255),
    tipoElemento VARCHAR(50) NOT NULL,
    cantidad INT NOT NULL DEFAULT 0,
    cantidadMinima INT NOT NULL DEFAULT 0,
    estado VARCHAR(30) NOT NULL,
    unidadMedida VARCHAR(30),
    idCategoria INT NOT NULL,
    idUbicacion INT NOT NULL,
    FOREIGN KEY (idCategoria) REFERENCES categorias(idCategoria),
    FOREIGN KEY (idUbicacion) REFERENCES ubicaciones(idUbicacion)
);

CREATE TABLE prestamos (
    idPrestamo INT AUTO_INCREMENT PRIMARY KEY,
    fechaSolicitud DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fechaAprobacion DATETIME,
    fechaDevolucionEsperada DATETIME,
    fechaDevolucionReal DATETIME,
    estado VARCHAR(30) NOT NULL DEFAULT 'Pendiente',
    observaciones VARCHAR(255),
    idUsuarioSolicitante INT NOT NULL,
    idUsuarioAprobador INT,
    FOREIGN KEY (idUsuarioSolicitante) REFERENCES usuarios(idUsuario),
    FOREIGN KEY (idUsuarioAprobador) REFERENCES usuarios(idUsuario)
);

CREATE TABLE detalle_prestamo (
    idDetallePrestamo INT AUTO_INCREMENT PRIMARY KEY,
    idPrestamo INT NOT NULL,
    idInventario INT NOT NULL,
    cantidad INT NOT NULL,
    observaciones VARCHAR(255),
    FOREIGN KEY (idPrestamo) REFERENCES prestamos(idPrestamo),
    FOREIGN KEY (idInventario) REFERENCES inventario(idInventario)
);

CREATE TABLE devoluciones (
    idDevolucion INT AUTO_INCREMENT PRIMARY KEY,
    fechaDevolucion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cantidadDevuelta INT NOT NULL,
    estadoElemento VARCHAR(30) NOT NULL,
    observaciones VARCHAR(255),
    idDetallePrestamo INT NOT NULL,
    idUsuarioRecibe INT NOT NULL,
    FOREIGN KEY (idDetallePrestamo) REFERENCES detalle_prestamo(idDetallePrestamo),
    FOREIGN KEY (idUsuarioRecibe) REFERENCES usuarios(idUsuario)
);

CREATE TABLE danos (
    idDano INT AUTO_INCREMENT PRIMARY KEY,
    fechaDano DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    descripcion VARCHAR(255) NOT NULL,
    cantidad INT NOT NULL,
    estado VARCHAR(50) NOT NULL,
    idInventario INT NOT NULL,
    idUsuarioResponsable INT NOT NULL,
    idPrestamo INT,
    FOREIGN KEY (idInventario) REFERENCES inventario(idInventario),
    FOREIGN KEY (idUsuarioResponsable) REFERENCES usuarios(idUsuario),
    FOREIGN KEY (idPrestamo) REFERENCES prestamos(idPrestamo)
);

CREATE TABLE perdidas (
    idPerdida INT AUTO_INCREMENT PRIMARY KEY,
    fechaPerdida DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    descripcion VARCHAR(255) NOT NULL,
    cantidad INT NOT NULL,
    observaciones VARCHAR(255),
    idInventario INT NOT NULL,
    idUsuarioResponsable INT NOT NULL,
    idPrestamo INT,
    FOREIGN KEY (idInventario) REFERENCES inventario(idInventario),
    FOREIGN KEY (idUsuarioResponsable) REFERENCES usuarios(idUsuario),
    FOREIGN KEY (idPrestamo) REFERENCES prestamos(idPrestamo)
);

CREATE TABLE movimientos_inventario (
    idMovimiento INT AUTO_INCREMENT PRIMARY KEY,
    tipoMovimiento VARCHAR(50) NOT NULL,
    fechaMovimiento DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cantidad INT NOT NULL,
    descripcion VARCHAR(255),
    idInventario INT NOT NULL,
    idUsuario INT NOT NULL,
    FOREIGN KEY (idInventario) REFERENCES inventario(idInventario),
    FOREIGN KEY (idUsuario) REFERENCES usuarios(idUsuario)
);

CREATE TABLE alertas (
    idAlerta INT AUTO_INCREMENT PRIMARY KEY,
    tipoAlerta VARCHAR(50) NOT NULL,
    mensaje VARCHAR(255) NOT NULL,
    fechaGeneracion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fechaAtencion DATETIME,
    estado VARCHAR(30) NOT NULL DEFAULT 'Pendiente',
    idInventario INT,
    idPrestamo INT,
    FOREIGN KEY (idInventario) REFERENCES inventario(idInventario),
    FOREIGN KEY (idPrestamo) REFERENCES prestamos(idPrestamo)
);

CREATE TABLE bajas (
    idBaja INT AUTO_INCREMENT PRIMARY KEY,
    fechaBaja DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cantidad INT NOT NULL,
    motivo VARCHAR(255) NOT NULL,
    observaciones VARCHAR(255),
    idInventario INT NOT NULL,
    idUsuario INT NOT NULL,
    FOREIGN KEY (idInventario) REFERENCES inventario(idInventario),
    FOREIGN KEY (idUsuario) REFERENCES usuarios(idUsuario)
);