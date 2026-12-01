-- =====================================================================
--  RoseMary · Script de estructura de la base de datos
--  Motor: MySQL 8.x (también válido en MariaDB 10.5+)
--  Uso:   mysql -u root -p < 01_estructura.sql
--  Es seguro volver a ejecutarlo: borra las tablas y las crea de nuevo.
-- =====================================================================

CREATE DATABASE IF NOT EXISTS rosemary
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE rosemary;

-- ---------------------------------------------------------------------
--  Borrado previo (primero las tablas que dependen de otras)
-- ---------------------------------------------------------------------
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS envio;
DROP TABLE IF EXISTS pago;
DROP TABLE IF EXISTS detalle_pedido;
DROP TABLE IF EXISTS pedido;
DROP TABLE IF EXISTS carrito_flores;
DROP TABLE IF EXISTS carrito;
DROP TABLE IF EXISTS flor;
DROP TABLE IF EXISTS categoria;
DROP TABLE IF EXISTS administrador;
DROP TABLE IF EXISTS cliente;
DROP TABLE IF EXISTS usuario;
SET FOREIGN_KEY_CHECKS = 1;

-- ---------------------------------------------------------------------
--  USUARIOS
--  usuario es la tabla base; cliente y administrador comparten su id
--  (herencia JOINED en Hibernate). La columna rol indica el tipo.
-- ---------------------------------------------------------------------
CREATE TABLE usuario (
  id             BIGINT       NOT NULL AUTO_INCREMENT,
  nombre         VARCHAR(100) NOT NULL,
  email          VARCHAR(150) NOT NULL,
  password_hash  VARCHAR(255) NOT NULL,
  rol            VARCHAR(20)  NOT NULL DEFAULT 'CLIENTE',
  PRIMARY KEY (id),
  UNIQUE KEY uk_usuario_email (email),
  CONSTRAINT ck_usuario_rol CHECK (rol IN ('CLIENTE', 'ADMIN'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE cliente (
  id_usuario     BIGINT       NOT NULL,
  PRIMARY KEY (id_usuario),
  CONSTRAINT fk_cliente_usuario FOREIGN KEY (id_usuario)
    REFERENCES usuario (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE administrador (
  id_usuario     BIGINT       NOT NULL,
  PRIMARY KEY (id_usuario),
  CONSTRAINT fk_administrador_usuario FOREIGN KEY (id_usuario)
    REFERENCES usuario (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
--  CATÁLOGO
-- ---------------------------------------------------------------------
CREATE TABLE categoria (
  id             BIGINT       NOT NULL AUTO_INCREMENT,
  nombre         VARCHAR(80)  NOT NULL,
  descripcion    VARCHAR(255),
  PRIMARY KEY (id),
  UNIQUE KEY uk_categoria_nombre (nombre)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE flor (
  id             BIGINT        NOT NULL AUTO_INCREMENT,
  nombre         VARCHAR(100)  NOT NULL,
  descripcion    VARCHAR(500),
  precio         DECIMAL(10,2) NOT NULL,
  stock          INT           NOT NULL DEFAULT 0,
  imagen         VARCHAR(255),
  id_categoria   BIGINT        NOT NULL,
  PRIMARY KEY (id),
  INDEX idx_flor_nombre (nombre),
  CONSTRAINT fk_flor_categoria FOREIGN KEY (id_categoria)
    REFERENCES categoria (id) ON DELETE RESTRICT,
  CONSTRAINT ck_flor_precio CHECK (precio >= 0),
  CONSTRAINT ck_flor_stock  CHECK (stock >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
--  CARRITO (cada cliente puede tener carritos; sus líneas van en
--  carrito_flores, una por cada flor con su cantidad)
-- ---------------------------------------------------------------------
CREATE TABLE carrito (
  id_carrito     BIGINT       NOT NULL AUTO_INCREMENT,
  id_usuario     BIGINT       NOT NULL,
  PRIMARY KEY (id_carrito),
  CONSTRAINT fk_carrito_cliente FOREIGN KEY (id_usuario)
    REFERENCES cliente (id_usuario) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE carrito_flores (
  id             BIGINT       NOT NULL AUTO_INCREMENT,
  id_carrito     BIGINT       NOT NULL,
  id_flor        BIGINT       NOT NULL,
  cantidad       INT          NOT NULL DEFAULT 1,
  PRIMARY KEY (id),
  UNIQUE KEY uk_carrito_flor (id_carrito, id_flor),
  CONSTRAINT fk_carritoflores_carrito FOREIGN KEY (id_carrito)
    REFERENCES carrito (id_carrito) ON DELETE CASCADE,
  CONSTRAINT fk_carritoflores_flor FOREIGN KEY (id_flor)
    REFERENCES flor (id) ON DELETE CASCADE,
  CONSTRAINT ck_carritoflores_cantidad CHECK (cantidad > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
--  PEDIDOS
-- ---------------------------------------------------------------------
CREATE TABLE pedido (
  id_pedido      BIGINT        NOT NULL AUTO_INCREMENT,
  id_usuario     BIGINT        NOT NULL,
  fecha          DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  estado         VARCHAR(20)   NOT NULL DEFAULT 'PENDIENTE',
  total          DECIMAL(10,2) NOT NULL DEFAULT 0,
  PRIMARY KEY (id_pedido),
  CONSTRAINT fk_pedido_usuario FOREIGN KEY (id_usuario)
    REFERENCES usuario (id) ON DELETE RESTRICT,
  CONSTRAINT ck_pedido_estado CHECK (estado IN ('PENDIENTE', 'PAGADO', 'ENVIADO', 'CANCELADO')),
  CONSTRAINT ck_pedido_total  CHECK (total >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- precio_unitario guarda el precio de la flor en el momento de la compra,
-- para que los pedidos antiguos no cambien si el precio se modifica después.
CREATE TABLE detalle_pedido (
  id               BIGINT        NOT NULL AUTO_INCREMENT,
  id_pedido        BIGINT        NOT NULL,
  id_flor          BIGINT        NOT NULL,
  cantidad         INT           NOT NULL,
  precio_unitario  DECIMAL(10,2) NOT NULL,
  subtotal         DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (id),
  CONSTRAINT fk_detalle_pedido FOREIGN KEY (id_pedido)
    REFERENCES pedido (id_pedido) ON DELETE CASCADE,
  CONSTRAINT fk_detalle_flor FOREIGN KEY (id_flor)
    REFERENCES flor (id) ON DELETE RESTRICT,
  CONSTRAINT ck_detalle_cantidad CHECK (cantidad > 0),
  CONSTRAINT ck_detalle_precio   CHECK (precio_unitario >= 0),
  CONSTRAINT ck_detalle_subtotal CHECK (subtotal >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Un pedido tiene como máximo un pago (UNIQUE sobre id_pedido)
CREATE TABLE pago (
  id             BIGINT        NOT NULL AUTO_INCREMENT,
  id_pedido      BIGINT        NOT NULL,
  metodo         VARCHAR(30)   NOT NULL,
  importe        DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uk_pago_pedido (id_pedido),
  CONSTRAINT fk_pago_pedido FOREIGN KEY (id_pedido)
    REFERENCES pedido (id_pedido) ON DELETE CASCADE,
  CONSTRAINT ck_pago_importe CHECK (importe >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- El envío comparte la clave con su pedido (relación 1 a 1)
CREATE TABLE envio (
  id_pedido      BIGINT       NOT NULL,
  direccion      VARCHAR(255) NOT NULL,
  fecha_envio    DATE,
  PRIMARY KEY (id_pedido),
  CONSTRAINT fk_envio_pedido FOREIGN KEY (id_pedido)
    REFERENCES pedido (id_pedido) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;