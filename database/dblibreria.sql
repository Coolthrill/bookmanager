-- Esquema compatible con las columnas conocidas del docente.
-- Datos de prueba ficticios: no son el conjunto original del profesor.
-- Selecciona una base vacía en phpMyAdmin antes de importar.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS publicadores (
 id_pub VARCHAR(4) NOT NULL PRIMARY KEY,
 nombre_pub VARCHAR(30) NOT NULL,
 ciudad VARCHAR(15) NOT NULL,
 estado VARCHAR(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS tiendas (
 id_tienda VARCHAR(4) NOT NULL PRIMARY KEY,
 nombre_tienda VARCHAR(40) NOT NULL,
 direcc_tienda VARCHAR(40) NOT NULL,
 ciudad VARCHAR(15) NOT NULL,
 estado VARCHAR(2) NOT NULL,
 pais VARCHAR(3) NOT NULL,
 cod_postal VARCHAR(5) NOT NULL,
 terminos VARCHAR(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS titulos (
 id_titulo VARCHAR(6) NOT NULL PRIMARY KEY,
 titulo VARCHAR(60) NOT NULL,
 tipo VARCHAR(15) NOT NULL,
 id_pub VARCHAR(4) NOT NULL,
 precio DOUBLE DEFAULT NULL,
 avance DOUBLE DEFAULT NULL,
 total_ventas INT DEFAULT NULL,
 notas VARCHAR(255) NOT NULL,
 fecha_pub DATETIME NOT NULL,
 contrato VARCHAR(1) NOT NULL,
 CONSTRAINT fk_titulo_publicador FOREIGN KEY (id_pub) REFERENCES publicadores(id_pub) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT IGNORE INTO publicadores VALUES ('P001','Editorial Horizonte','Santo Domingo','DN'),('P002','Ediciones del Caribe','Santiago','ST'),('P003','Editorial Punto y Letra','Santo Domingo','DN');
INSERT IGNORE INTO tiendas VALUES ('T001','Librería Central','Av. Principal','Santo Domingo','DN','DOM','10101','Cont.'),('T002','Lecturas del Cibao','Calle del Sol','Santiago','ST','DOM','51000','30d');
INSERT IGNORE INTO titulos VALUES ('L00001','Introducción a la programación','Tecnología','P001',850,0,12,'Edición de demostración','2025-03-10 00:00:00','1'),('L00002','Historias del Caribe','Literatura','P002',650,0,5,'Edición de demostración','2024-08-20 00:00:00','1'),('L00003','Fundamentos de bases de datos','Tecnología','P003',950,0,8,'Edición de demostración','2026-01-15 00:00:00','1');
