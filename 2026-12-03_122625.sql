SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `actividades`;
CREATE TABLE `actividades` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `docente_id` int(11) NOT NULL,
  `materia_id` int(11) NOT NULL,
  `grupo_id` int(11) NOT NULL,
  `tipo` enum('tarea','proyecto','parcial') NOT NULL DEFAULT 'tarea',
  `titulo` varchar(150) NOT NULL,
  `descripcion` text NOT NULL,
  `rubrica` text NOT NULL,
  `limite` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `docente_id` (`docente_id`),
  KEY `materia_id` (`materia_id`),
  KEY `grupo_id` (`grupo_id`),
  CONSTRAINT `actividades_ibfk_1` FOREIGN KEY (`docente_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `actividades_ibfk_2` FOREIGN KEY (`materia_id`) REFERENCES `materias` (`id`),
  CONSTRAINT `actividades_ibfk_3` FOREIGN KEY (`grupo_id`) REFERENCES `grupos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `actividades` VALUES ('1','4','1','1','tarea','Ejercicios de álgebra','Resuelve los 10 ejercicios.','Un punto por ejercicio.','2026-12-10 23:59:00');
DROP TABLE IF EXISTS `alertas`;
CREATE TABLE `alertas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tipo` varchar(80) NOT NULL,
  `gravedad` enum('baja','media','alta','critica') NOT NULL,
  `detalle` varchar(400) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `ip` varchar(45) NOT NULL,
  `veces` int(11) NOT NULL DEFAULT 1,
  `atendida` tinyint(4) NOT NULL DEFAULT 0,
  `fecha` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `atendida` (`atendida`,`fecha`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `alertas_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `alertas` VALUES ('1','Entrada desde un equipo nuevo','media','Emergencia Demo (emergencia) entró desde un equipo no conocido.','10','::1','1','0','2026-12-03 12:17:41');
DROP TABLE IF EXISTS `auditoria`;
CREATE TABLE `auditoria` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) DEFAULT NULL,
  `accion` varchar(80) NOT NULL,
  `detalle` varchar(500) NOT NULL DEFAULT '',
  `fecha` datetime NOT NULL DEFAULT current_timestamp(),
  `firma` char(64) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `auditoria_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `aulas`;
CREATE TABLE `aulas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(40) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `aulas` VALUES ('1','Aula 101');
INSERT INTO `aulas` VALUES ('2','Aula 102');
INSERT INTO `aulas` VALUES ('3','Laboratorio');
DROP TABLE IF EXISTS `avisos`;
CREATE TABLE `avisos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `autor_id` int(11) NOT NULL,
  `tipo` enum('beca','programa','evento','operativo','mantenimiento','torneo') NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `contenido` text NOT NULL,
  `cierra` date DEFAULT NULL,
  `abierto` tinyint(4) NOT NULL DEFAULT 1,
  `creado` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `autor_id` (`autor_id`),
  CONSTRAINT `avisos_ibfk_1` FOREIGN KEY (`autor_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `avisos` VALUES ('1','2','beca','Beca de prueba','Este es un aviso ficticio.',NULL,'1','2026-12-03 09:38:13');
DROP TABLE IF EXISTS `bloques`;
CREATE TABLE `bloques` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `inicio` time NOT NULL,
  `fin` time NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `inicio` (`inicio`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `bloques` VALUES ('1','07:00:00','08:00:00');
INSERT INTO `bloques` VALUES ('2','08:00:00','09:00:00');
INSERT INTO `bloques` VALUES ('3','09:00:00','10:00:00');
INSERT INTO `bloques` VALUES ('4','10:00:00','11:00:00');
INSERT INTO `bloques` VALUES ('5','11:00:00','12:00:00');
INSERT INTO `bloques` VALUES ('6','12:00:00','13:00:00');
INSERT INTO `bloques` VALUES ('7','13:00:00','14:00:00');
INSERT INTO `bloques` VALUES ('8','14:00:00','15:00:00');
DROP TABLE IF EXISTS `calificaciones`;
CREATE TABLE `calificaciones` (
  `actividad_id` int(11) NOT NULL,
  `alumno_id` int(11) NOT NULL,
  `nota` decimal(4,1) NOT NULL,
  `comentario` varchar(300) NOT NULL DEFAULT '',
  PRIMARY KEY (`actividad_id`,`alumno_id`),
  KEY `alumno_id` (`alumno_id`),
  CONSTRAINT `calificaciones_ibfk_1` FOREIGN KEY (`actividad_id`) REFERENCES `actividades` (`id`),
  CONSTRAINT `calificaciones_ibfk_2` FOREIGN KEY (`alumno_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `carreras`;
CREATE TABLE `carreras` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `carreras` VALUES ('2','Administración de Empresas');
INSERT INTO `carreras` VALUES ('3','Derecho');
INSERT INTO `carreras` VALUES ('1','Ingeniería en Software');
INSERT INTO `carreras` VALUES ('4','Psicología');
DROP TABLE IF EXISTS `carteras`;
CREATE TABLE `carteras` (
  `usuario_id` int(11) NOT NULL,
  `saldo` decimal(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`usuario_id`),
  CONSTRAINT `carteras_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `carteras` VALUES ('6','500.00');
INSERT INTO `carteras` VALUES ('7','500.00');
INSERT INTO `carteras` VALUES ('8','500.00');
INSERT INTO `carteras` VALUES ('9','500.00');
DROP TABLE IF EXISTS `cola_correos`;
CREATE TABLE `cola_correos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `para` varchar(150) NOT NULL,
  `asunto` varchar(200) NOT NULL,
  `cuerpo` text NOT NULL,
  `estado` enum('pendiente','enviado','error') NOT NULL DEFAULT 'pendiente',
  `intentos` int(11) NOT NULL DEFAULT 0,
  `creado` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `cola_correos` VALUES ('1','coordinador@ejemplo.test','Alerta de seguridad (media): Entrada desde un equipo nuevo','Emergencia Demo (emergencia) entró desde un equipo no conocido.\n\nFecha: 03/12/2026 12:17\nOrigen: ::1\n\nRevisa el panel de seguridad. Si no lo reconoces, entra con la cuenta de emergencia y bloquea.','pendiente','0','2026-12-03 12:17:41');
INSERT INTO `cola_correos` VALUES ('2','emergencia@ejemplo.test','Alerta de seguridad (media): Entrada desde un equipo nuevo','Emergencia Demo (emergencia) entró desde un equipo no conocido.\n\nFecha: 03/12/2026 12:17\nOrigen: ::1\n\nRevisa el panel de seguridad. Si no lo reconoces, entra con la cuenta de emergencia y bloquea.','pendiente','0','2026-12-03 12:17:41');
INSERT INTO `cola_correos` VALUES ('3','emergencia@ejemplo.test','Entraste desde un equipo nuevo','Si no fuiste tú, avisa a Coordinación de inmediato.','pendiente','0','2026-12-03 12:17:41');
DROP TABLE IF EXISTS `disponibilidad`;
CREATE TABLE `disponibilidad` (
  `periodo_id` int(11) NOT NULL,
  `docente_id` int(11) NOT NULL,
  `dia` tinyint(4) NOT NULL,
  `bloque_id` int(11) NOT NULL,
  PRIMARY KEY (`periodo_id`,`docente_id`,`dia`,`bloque_id`),
  KEY `docente_id` (`docente_id`),
  KEY `bloque_id` (`bloque_id`),
  CONSTRAINT `disponibilidad_ibfk_1` FOREIGN KEY (`periodo_id`) REFERENCES `periodos` (`id`),
  CONSTRAINT `disponibilidad_ibfk_2` FOREIGN KEY (`docente_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `disponibilidad_ibfk_3` FOREIGN KEY (`bloque_id`) REFERENCES `bloques` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `disponibilidad` VALUES ('1','4','1','1');
INSERT INTO `disponibilidad` VALUES ('1','4','1','2');
INSERT INTO `disponibilidad` VALUES ('1','4','1','3');
INSERT INTO `disponibilidad` VALUES ('1','4','1','4');
INSERT INTO `disponibilidad` VALUES ('1','4','1','5');
INSERT INTO `disponibilidad` VALUES ('1','4','2','1');
INSERT INTO `disponibilidad` VALUES ('1','4','2','2');
INSERT INTO `disponibilidad` VALUES ('1','4','2','3');
INSERT INTO `disponibilidad` VALUES ('1','4','2','4');
INSERT INTO `disponibilidad` VALUES ('1','4','2','5');
INSERT INTO `disponibilidad` VALUES ('1','4','3','1');
INSERT INTO `disponibilidad` VALUES ('1','4','3','2');
INSERT INTO `disponibilidad` VALUES ('1','4','3','3');
INSERT INTO `disponibilidad` VALUES ('1','4','3','4');
INSERT INTO `disponibilidad` VALUES ('1','4','3','5');
INSERT INTO `disponibilidad` VALUES ('1','4','4','1');
INSERT INTO `disponibilidad` VALUES ('1','4','4','2');
INSERT INTO `disponibilidad` VALUES ('1','4','4','3');
INSERT INTO `disponibilidad` VALUES ('1','4','4','4');
INSERT INTO `disponibilidad` VALUES ('1','4','4','5');
INSERT INTO `disponibilidad` VALUES ('1','4','5','1');
INSERT INTO `disponibilidad` VALUES ('1','4','5','2');
INSERT INTO `disponibilidad` VALUES ('1','4','5','3');
INSERT INTO `disponibilidad` VALUES ('1','4','5','4');
INSERT INTO `disponibilidad` VALUES ('1','4','5','5');
INSERT INTO `disponibilidad` VALUES ('1','5','1','1');
INSERT INTO `disponibilidad` VALUES ('1','5','1','2');
INSERT INTO `disponibilidad` VALUES ('1','5','1','3');
INSERT INTO `disponibilidad` VALUES ('1','5','1','4');
INSERT INTO `disponibilidad` VALUES ('1','5','1','5');
INSERT INTO `disponibilidad` VALUES ('1','5','2','1');
INSERT INTO `disponibilidad` VALUES ('1','5','2','2');
INSERT INTO `disponibilidad` VALUES ('1','5','2','3');
INSERT INTO `disponibilidad` VALUES ('1','5','2','4');
INSERT INTO `disponibilidad` VALUES ('1','5','2','5');
INSERT INTO `disponibilidad` VALUES ('1','5','3','1');
INSERT INTO `disponibilidad` VALUES ('1','5','3','2');
INSERT INTO `disponibilidad` VALUES ('1','5','3','3');
INSERT INTO `disponibilidad` VALUES ('1','5','3','4');
INSERT INTO `disponibilidad` VALUES ('1','5','3','5');
INSERT INTO `disponibilidad` VALUES ('1','5','4','1');
INSERT INTO `disponibilidad` VALUES ('1','5','4','2');
INSERT INTO `disponibilidad` VALUES ('1','5','4','3');
INSERT INTO `disponibilidad` VALUES ('1','5','4','4');
INSERT INTO `disponibilidad` VALUES ('1','5','4','5');
INSERT INTO `disponibilidad` VALUES ('1','5','5','1');
INSERT INTO `disponibilidad` VALUES ('1','5','5','2');
INSERT INTO `disponibilidad` VALUES ('1','5','5','3');
INSERT INTO `disponibilidad` VALUES ('1','5','5','4');
INSERT INTO `disponibilidad` VALUES ('1','5','5','5');
DROP TABLE IF EXISTS `entregas`;
CREATE TABLE `entregas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `actividad_id` int(11) NOT NULL,
  `alumno_id` int(11) NOT NULL,
  `archivo` varchar(80) NOT NULL,
  `nombre_original` varchar(200) NOT NULL,
  `fecha` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `actividad_id` (`actividad_id`,`alumno_id`),
  KEY `alumno_id` (`alumno_id`),
  CONSTRAINT `entregas_ibfk_1` FOREIGN KEY (`actividad_id`) REFERENCES `actividades` (`id`),
  CONSTRAINT `entregas_ibfk_2` FOREIGN KEY (`alumno_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `equipos`;
CREATE TABLE `equipos` (
  `usuario_id` int(11) NOT NULL,
  `huella` char(64) NOT NULL,
  `fecha` datetime NOT NULL,
  PRIMARY KEY (`usuario_id`,`huella`),
  CONSTRAINT `equipos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `equipos` VALUES ('1','58e480ec59053d51ba6a9487fa71327dbe03bfec69b702605b06b7a1cc20ab9b','2026-12-03 12:18:08');
INSERT INTO `equipos` VALUES ('10','58e480ec59053d51ba6a9487fa71327dbe03bfec69b702605b06b7a1cc20ab9b','2026-12-03 12:17:41');
DROP TABLE IF EXISTS `eventos`;
CREATE TABLE `eventos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) NOT NULL,
  `tipo` enum('examen','entrega','inhabil','evento') NOT NULL,
  `inicio` date NOT NULL,
  `fin` date NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `eventos` VALUES ('1','Examen de prueba','examen','2026-12-08','2026-12-08');
DROP TABLE IF EXISTS `eventos_seguridad`;
CREATE TABLE `eventos_seguridad` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tipo` varchar(40) NOT NULL,
  `clave` varchar(150) NOT NULL,
  `fecha` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `tipo` (`tipo`,`clave`,`fecha`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `fondos`;
CREATE TABLE `fondos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tipo` enum('ingreso','egreso','presupuesto') NOT NULL,
  `concepto` varchar(200) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `fecha` date NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `grupos`;
CREATE TABLE `grupos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(40) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `grupos` VALUES ('1','1A');
INSERT INTO `grupos` VALUES ('2','1B');
DROP TABLE IF EXISTS `horarios`;
CREATE TABLE `horarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `periodo_id` int(11) NOT NULL,
  `dia` tinyint(4) NOT NULL,
  `bloque_id` int(11) NOT NULL,
  `docente_id` int(11) NOT NULL,
  `materia_id` int(11) NOT NULL,
  `grupo_id` int(11) NOT NULL,
  `aula_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `choque_docente` (`periodo_id`,`dia`,`bloque_id`,`docente_id`),
  UNIQUE KEY `choque_aula` (`periodo_id`,`dia`,`bloque_id`,`aula_id`),
  UNIQUE KEY `choque_grupo` (`periodo_id`,`dia`,`bloque_id`,`grupo_id`),
  KEY `bloque_id` (`bloque_id`),
  KEY `docente_id` (`docente_id`),
  KEY `materia_id` (`materia_id`),
  KEY `grupo_id` (`grupo_id`),
  KEY `aula_id` (`aula_id`),
  CONSTRAINT `horarios_ibfk_1` FOREIGN KEY (`periodo_id`) REFERENCES `periodos` (`id`),
  CONSTRAINT `horarios_ibfk_2` FOREIGN KEY (`bloque_id`) REFERENCES `bloques` (`id`),
  CONSTRAINT `horarios_ibfk_3` FOREIGN KEY (`docente_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `horarios_ibfk_4` FOREIGN KEY (`materia_id`) REFERENCES `materias` (`id`),
  CONSTRAINT `horarios_ibfk_5` FOREIGN KEY (`grupo_id`) REFERENCES `grupos` (`id`),
  CONSTRAINT `horarios_ibfk_6` FOREIGN KEY (`aula_id`) REFERENCES `aulas` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `horarios` VALUES ('1','1','1','1','4','1','1','1');
INSERT INTO `horarios` VALUES ('2','1','3','1','4','1','1','1');
INSERT INTO `horarios` VALUES ('3','1','2','2','4','2','1','3');
INSERT INTO `horarios` VALUES ('4','1','1','1','5','3','2','2');
DROP TABLE IF EXISTS `intentos_login`;
CREATE TABLE `intentos_login` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `correo` varchar(150) NOT NULL,
  `ip` varchar(45) NOT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `correo` (`correo`,`fecha`),
  KEY `ip` (`ip`,`fecha`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `materias`;
CREATE TABLE `materias` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `creditos` tinyint(4) NOT NULL DEFAULT 6,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `materias` VALUES ('1','Cálculo','6');
INSERT INTO `materias` VALUES ('2','Programación','6');
INSERT INTO `materias` VALUES ('3','Inglés','6');
INSERT INTO `materias` VALUES ('4','Física','6');
DROP TABLE IF EXISTS `movimientos`;
CREATE TABLE `movimientos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `concepto` varchar(200) NOT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `movimientos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `pedidos`;
CREATE TABLE `pedidos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `alumno_id` int(11) NOT NULL,
  `tienda_id` int(11) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `recoger` datetime NOT NULL,
  `estado` enum('pagado','listo','entregado','cancelado') NOT NULL DEFAULT 'pagado',
  `creado` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `alumno_id` (`alumno_id`),
  KEY `tienda_id` (`tienda_id`),
  CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`alumno_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `pedidos_ibfk_2` FOREIGN KEY (`tienda_id`) REFERENCES `tiendas` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `pedido_detalle`;
CREATE TABLE `pedido_detalle` (
  `pedido_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  PRIMARY KEY (`pedido_id`,`producto_id`),
  KEY `producto_id` (`producto_id`),
  CONSTRAINT `pedido_detalle_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`),
  CONSTRAINT `pedido_detalle_ibfk_2` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `periodos`;
CREATE TABLE `periodos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) NOT NULL,
  `activo` tinyint(4) NOT NULL DEFAULT 0,
  `publicado` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `periodos` VALUES ('1','Enero-Junio 2027','1','0');
DROP TABLE IF EXISTS `productos`;
CREATE TABLE `productos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tienda_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `existencias` int(11) NOT NULL,
  `activo` tinyint(4) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `tienda_id` (`tienda_id`),
  CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`tienda_id`) REFERENCES `tiendas` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `productos` VALUES ('1','1','Galletas','15.50','10','1');
INSERT INTO `productos` VALUES ('2','1','Agua','12.00','20','1');
INSERT INTO `productos` VALUES ('3','2','Cuaderno','35.00','5','1');
DROP TABLE IF EXISTS `proyectos`;
CREATE TABLE `proyectos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `alumno_id` int(11) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `descripcion` text NOT NULL,
  `estado` enum('idea','en_proceso','terminado') NOT NULL DEFAULT 'idea',
  PRIMARY KEY (`id`),
  KEY `alumno_id` (`alumno_id`),
  CONSTRAINT `proyectos_ibfk_1` FOREIGN KEY (`alumno_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `reportes_servicio`;
CREATE TABLE `reportes_servicio` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `alumno_id` int(11) NOT NULL,
  `mes` char(7) NOT NULL,
  `horas` int(11) NOT NULL,
  `descripcion` varchar(500) NOT NULL,
  `estado` enum('pendiente','validado','rechazado') NOT NULL DEFAULT 'pendiente',
  PRIMARY KEY (`id`),
  KEY `alumno_id` (`alumno_id`),
  CONSTRAINT `reportes_servicio_ibfk_1` FOREIGN KEY (`alumno_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `servicio_social`;
CREATE TABLE `servicio_social` (
  `alumno_id` int(11) NOT NULL,
  `meta` int(11) NOT NULL DEFAULT 480,
  `titulacion` enum('sin_iniciar','documentos','en_revision','aprobado','titulado') NOT NULL DEFAULT 'sin_iniciar',
  PRIMARY KEY (`alumno_id`),
  CONSTRAINT `servicio_social_ibfk_1` FOREIGN KEY (`alumno_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `servicio_social` VALUES ('6','480','sin_iniciar');
INSERT INTO `servicio_social` VALUES ('7','480','sin_iniciar');
INSERT INTO `servicio_social` VALUES ('8','480','sin_iniciar');
INSERT INTO `servicio_social` VALUES ('9','480','sin_iniciar');
DROP TABLE IF EXISTS `sistema`;
CREATE TABLE `sistema` (
  `clave` varchar(40) NOT NULL,
  `valor` varchar(400) NOT NULL,
  PRIMARY KEY (`clave`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `sistema` VALUES ('auditoria','0:6be44775b3f06bb951d5aa1d07dc7971c75951428aedb02fef1468b24623e06f');
INSERT INTO `sistema` VALUES ('modo','normal');
DROP TABLE IF EXISTS `tiendas`;
CREATE TABLE `tiendas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `alumno_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(500) NOT NULL,
  `estado` enum('pendiente','activa','rechazada') NOT NULL DEFAULT 'pendiente',
  `motivo` varchar(300) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `alumno_id` (`alumno_id`),
  CONSTRAINT `tiendas_ibfk_1` FOREIGN KEY (`alumno_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `tiendas` VALUES ('1','7','Snacks Demo','Botanas','activa','');
INSERT INTO `tiendas` VALUES ('2','8','Papelería Demo','Útiles','pendiente','');
DROP TABLE IF EXISTS `tokens`;
CREATE TABLE `tokens` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `hash` char(64) NOT NULL,
  `expira` datetime NOT NULL,
  `usado` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `hash` (`hash`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `tokens_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `tutorias`;
CREATE TABLE `tutorias` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `docente_id` int(11) NOT NULL,
  `alumno_id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `bloque_id` int(11) NOT NULL,
  `tema` varchar(200) NOT NULL,
  `estado` enum('solicitada','confirmada','validada','cancelada') NOT NULL DEFAULT 'solicitada',
  `ocupado` tinyint(4) DEFAULT 1 COMMENT 'NULL al cancelar: libera el bloque',
  PRIMARY KEY (`id`),
  UNIQUE KEY `choque_tutor` (`docente_id`,`fecha`,`bloque_id`,`ocupado`),
  UNIQUE KEY `choque_alumno` (`alumno_id`,`fecha`,`bloque_id`,`ocupado`),
  KEY `bloque_id` (`bloque_id`),
  CONSTRAINT `tutorias_ibfk_1` FOREIGN KEY (`docente_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `tutorias_ibfk_2` FOREIGN KEY (`alumno_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `tutorias_ibfk_3` FOREIGN KEY (`bloque_id`) REFERENCES `bloques` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `usuarios`;
CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `correo` varchar(150) NOT NULL,
  `clave` varchar(255) NOT NULL,
  `rol` enum('coordinador','vinculacion','administracion','docente','alumno','emergencia') NOT NULL,
  `permisos` text DEFAULT NULL COMMENT 'JSON con paginas permitidas; NULL = todas las del rol',
  `matricula` varchar(20) DEFAULT NULL,
  `grupo_id` int(11) DEFAULT NULL,
  `es_tutor` tinyint(4) NOT NULL DEFAULT 0,
  `cuota_tutorias` int(11) NOT NULL DEFAULT 0 COMMENT 'horas por semana',
  `telefono` varchar(255) DEFAULT NULL,
  `activo` tinyint(4) NOT NULL DEFAULT 1,
  `creado` datetime NOT NULL DEFAULT current_timestamp(),
  `bloqueado` tinyint(4) NOT NULL DEFAULT 0,
  `suspendido_hasta` datetime DEFAULT NULL,
  `sesion_v` int(11) NOT NULL DEFAULT 0,
  `totp` varchar(255) DEFAULT NULL,
  `totp_paso` bigint(20) NOT NULL DEFAULT 0,
  `carrera_id` int(11) DEFAULT NULL,
  `semestre` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `correo` (`correo`),
  UNIQUE KEY `matricula` (`matricula`),
  KEY `grupo_id` (`grupo_id`),
  CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`grupo_id`) REFERENCES `grupos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `usuarios` VALUES ('1','Coordinación Demo','coordinador@ejemplo.test','$2y$10$bReGx0a2zH2XCMSIriLegeF.JdTNcJxf.9JFtv3c2DKkSfBtcyLnK','coordinador',NULL,NULL,NULL,'0','0',NULL,'1','2026-12-03 09:38:12','0',NULL,'0',NULL,'0',NULL,NULL);
INSERT INTO `usuarios` VALUES ('2','Vinculación Demo','vinculacion@ejemplo.test','$2y$10$yYdYZA0GzRmLROGB8r/EN.s3KTH1aKR.gO1/EduJBk5AOoSNPLOJa','vinculacion',NULL,NULL,NULL,'0','0',NULL,'1','2026-12-03 09:38:12','0',NULL,'0',NULL,'0',NULL,NULL);
INSERT INTO `usuarios` VALUES ('3','Administración Demo','administracion@ejemplo.test','$2y$10$4NGxBT2QSn6ZTcpdxyfK2ekz9uv1gGgKzJeEfpeJLsOuRTjjBBJDm','administracion',NULL,NULL,NULL,'0','0',NULL,'1','2026-12-03 09:38:12','0',NULL,'0',NULL,'0',NULL,NULL);
INSERT INTO `usuarios` VALUES ('4','Docente Uno','docente@ejemplo.test','$2y$10$823uSvCOThZ34i20BChrq.SQKg7u9KnR3d6M35cNLJrW1/dmGTEoi','docente',NULL,NULL,NULL,'0','4',NULL,'1','2026-12-03 09:38:12','0',NULL,'0',NULL,'0',NULL,NULL);
INSERT INTO `usuarios` VALUES ('5','Docente Dos','docente2@ejemplo.test','$2y$10$9nbkfU/Ie0TG02WFDGTTNe/YYLJCxcmY4yMn0sRk4d8XErhfSqkCG','docente',NULL,NULL,NULL,'0','3',NULL,'1','2026-12-03 09:38:12','0',NULL,'0',NULL,'0',NULL,NULL);
INSERT INTO `usuarios` VALUES ('6','Alumno 1','alumno@ejemplo.test','$2y$10$vR9SL9V2nO0jmnnBMTwZqOaVxyrGSK7aFPsERNkae4W8F/QD9rbtO','alumno',NULL,'20270001','1','0','0',NULL,'1','2026-12-03 09:38:12','0',NULL,'0',NULL,'0','1','1');
INSERT INTO `usuarios` VALUES ('7','Alumno 2','alumno2@ejemplo.test','$2y$10$3Sq04n56gVUjEtk8D9..ROHWxkLrbX2xXPo7zhoMtNHyHkz.4NM.m','alumno',NULL,'20270002','1','0','0',NULL,'1','2026-12-03 09:38:12','0',NULL,'0',NULL,'0','2','1');
INSERT INTO `usuarios` VALUES ('8','Alumno 3','alumno3@ejemplo.test','$2y$10$IQMg8n6oVON22KBSK3kTuO4JnAlChUkhq3HpEbp40Hc8SaQ8J9CtO','alumno',NULL,'20270003','2','0','0',NULL,'1','2026-12-03 09:38:12','0',NULL,'0',NULL,'0','1','1');
INSERT INTO `usuarios` VALUES ('9','Alumno 4','alumno4@ejemplo.test','$2y$10$Swwzc.RnKHhVDfz5N8gwi.9APjg8Mx2M.w4qBMm9zY0ImJEHGzl3.','alumno',NULL,'20270004','2','0','0',NULL,'1','2026-12-03 09:38:13','0',NULL,'0',NULL,'0','2','1');
INSERT INTO `usuarios` VALUES ('10','Emergencia Demo','emergencia@ejemplo.test','$2y$10$bReGx0a2zH2XCMSIriLegeF.JdTNcJxf.9JFtv3c2DKkSfBtcyLnK','emergencia',NULL,NULL,NULL,'0','0',NULL,'1','2026-12-03 12:16:54','0',NULL,'0',NULL,'0',NULL,NULL);
SET FOREIGN_KEY_CHECKS=1;
