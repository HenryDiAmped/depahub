CREATE DATABASE IF NOT EXISTS `db_depahub` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `db_depahub`;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `ingresos`, `egresos`, `balances_mensuales`, `cuentas`, `contratos`, `inquilinos`, `inmuebles`, `propiedades`, `administradores`;

SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE `administradores` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `fecha_registro` date NOT NULL,
  `utilidad_total` decimal(10,2) NOT NULL,
  `dni` varchar(8) NOT NULL,
  `telefono` varchar(9) DEFAULT NULL,
  `email` varchar(45) NOT NULL,
  `nombre_completo` varchar(45) NOT NULL,
  `password` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKoalsq7vjdf5m56vehnn1vchpa` (`dni`),
  UNIQUE KEY `UKb30tmqkasj8a7pab2bowag73l` (`email`),
  UNIQUE KEY `UK75h83pd65xeodjk6gss4lhwma` (`telefono`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `administradores` VALUES ('2026-11-03', 0.00, '12345678', 1, '123456789', 'henry@gmail.com', 'Henry', '$2a$10$za70d7jZdKKhJFSJ.Fhkbu8H1ITCQMU3nY40.viAUDYVZ2LMswaDW');

CREATE TABLE `propiedades` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `administrador_id` bigint NOT NULL,
  `direccion` varchar(45) NOT NULL,
  `distrito` varchar(45) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK7jbkrxel6uk8sktu8l7p5qqt4` (`nombre`),
  KEY `FKb1o2wvp9wj64y2p0uyivu0dm5` (`administrador_id`),
  CONSTRAINT `FKb1o2wvp9wj64y2p0uyivu0dm5` FOREIGN KEY (`administrador_id`) REFERENCES `administradores` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `inmuebles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `propiedad_id` bigint NOT NULL,
  `piso` int NOT NULL,
  `precio_base` decimal(10,2) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `estado` enum('DISPONIBLE','MANTENIMIENTO','OCUPADO') NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK7u99aylitucy29956yw0vjbrb` (`propiedad_id`),
  CONSTRAINT `FK7u99aylitucy29956yw0vjbrb` FOREIGN KEY (`propiedad_id`) REFERENCES `propiedades` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `inquilinos` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `inmueble_id` bigint DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `dni` varchar(8) NOT NULL,
  `telefono` varchar(9) NOT NULL,
  `email` varchar(45) NOT NULL,
  `nombre_completo` varchar(45) NOT NULL,
  `estado` enum('ACTIVO','RETIRADO') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKg7loysl0v1dtmt1ougm9c1u6k` (`dni`),
  UNIQUE KEY `UKblueiklph7y237ukxjqua5e0b` (`telefono`),
  UNIQUE KEY `UKf0y9vmijk15kd1nlfqh6vsv33` (`inmueble_id`),
  CONSTRAINT `FK54x21dnymf3w7c58sbh9ih1kt` FOREIGN KEY (`inmueble_id`) REFERENCES `inmuebles` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `contratos` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `administrador_id` bigint NOT NULL,
  `inquilino_id` bigint NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `fecha_registro` date NOT NULL,
  `frecuencia` int NOT NULL,
  `garantia` decimal(10,2) NOT NULL,
  `monto_alquiler` decimal(10,2) NOT NULL,
  `numero_cuotas` int NOT NULL,
  `condiciones` varchar(200) DEFAULT NULL,
  `estado` enum('ACTIVO','CANCELADO','FINALIZADO') NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKaowp2aqqsa7c7y34tuxxpyjep` (`administrador_id`),
  KEY `FKfhf9a42frosieatq72y9nxp3t` (`inquilino_id`),
  CONSTRAINT `FKaowp2aqqsa7c7y34tuxxpyjep` FOREIGN KEY (`administrador_id`) REFERENCES `administradores` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `FKfhf9a42frosieatq72y9nxp3t` FOREIGN KEY (`inquilino_id`) REFERENCES `inquilinos` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `cuentas` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `administrador_id` bigint NOT NULL,
  `contrato_id` bigint DEFAULT NULL,
  `inquilino_id` bigint NOT NULL,
  `fecha_emitida` date NOT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `importe` decimal(10,2) NOT NULL,
  `concepto` varchar(45) NOT NULL,
  `estado` enum('PENDIENTE','SALDADA') NOT NULL,
  `tipo` enum('POR_COBRAR','POR_PAGAR') NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK1bqa95cuh0b3ltbbiv4l6ft9f` (`administrador_id`),
  KEY `FK827vmom9tsin4sn1k25m2q35k` (`contrato_id`),
  KEY `FKqlqil8jbt9jvoihg6d55j6s8e` (`inquilino_id`),
  CONSTRAINT `FK1bqa95cuh0b3ltbbiv4l6ft9f` FOREIGN KEY (`administrador_id`) REFERENCES `administradores` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `FK827vmom9tsin4sn1k25m2q35k` FOREIGN KEY (`contrato_id`) REFERENCES `contratos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `FKqlqil8jbt9jvoihg6d55j6s8e` FOREIGN KEY (`inquilino_id`) REFERENCES `inquilinos` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `balances_mensuales` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `administrador_id` bigint NOT NULL,
  `anio` int NOT NULL,
  `mes` int NOT NULL,
  `fecha_generacion` date NOT NULL,
  `total_egresos` decimal(10,2) NOT NULL,
  `total_ingresos` decimal(10,2) NOT NULL,
  `utilidad` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKhslkmm7tml7s1a1268v40hbv9` (`administrador_id`,`mes`,`anio`),
  CONSTRAINT `FK71m5rd13muiuf5age2e280nsc` FOREIGN KEY (`administrador_id`) REFERENCES `administradores` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `egresos` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `balance_id` bigint NOT NULL,
  `fecha` date NOT NULL,
  `importe` decimal(10,2) NOT NULL,
  `concepto` varchar(45) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKcr4d2b2wb4khxiqivjfbe1cnu` (`balance_id`),
  CONSTRAINT `FKcr4d2b2wb4khxiqivjfbe1cnu` FOREIGN KEY (`balance_id`) REFERENCES `balances_mensuales` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `ingresos` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `balance_id` bigint NOT NULL,
  `fecha` date NOT NULL,
  `importe` decimal(10,2) NOT NULL,
  `concepto` varchar(45) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKd0c1vow6f5illd72p4mr6wynn` (`balance_id`),
  CONSTRAINT `FKd0c1vow6f5illd72p4mr6wynn` FOREIGN KEY (`balance_id`) REFERENCES `balances_mensuales` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
```[cite: 1, 2, 3, 4, 5, 6, 7, 8, 9]