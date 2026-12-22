-- 00_setup_tabla_silos.sql
-- Crea y carga las tablas silos y sensores de una planta de acopio de granos.
-- Se puede ejecutar completo las veces que haga falta: borra las tablas y las vuelve a crear.

DROP TABLE IF EXISTS sensores;   -- primero la que depende de silos
DROP TABLE IF EXISTS silos;

CREATE TABLE silos (
    id           SERIAL PRIMARY KEY,
    nombre       VARCHAR(30),
    grano        VARCHAR(20),
    capacidad_t  INTEGER,
    stock_t      INTEGER,
    temp_c       NUMERIC(4,1),
    sector       CHAR(1)
);

INSERT INTO silos (nombre, grano, capacidad_t, stock_t, temp_c, sector) VALUES
('Silo Norte 1', 'Soja',    800, 620,  24.5, 'A'),
('Silo Norte 2', 'Soja',    800, 790,  27.1, 'A'),
('Silo Norte 3', 'Maíz',    600, 150,  22.0, 'A'),
('Silo Sur 1',   'Trigo',   500, 480,  31.4, 'B'),
('Silo Sur 2',   'Maíz',    600, 0,    19.8, 'B'),
('Silo Sur 3',   'Girasol', 400, 310,  26.3, 'B'),
('Silo Este 1',  'Soja',   1000, 940,  29.7, 'C'),
('Silo Este 2',  'Trigo',   500, 220,  23.4, 'C'),
('Silo Este 3',  'Sorgo',   300, 275,  33.0, 'C'),
('Silo Oeste 1', 'Maíz',    700, 560,  25.2, 'D'),
('Silo Oeste 2', 'Maíz',    700, NULL, NULL, 'D'),   -- sensores sin lectura
('Silo Oeste 3', NULL,      500, 0,    NULL, 'D');   -- vacío y sin grano asignado

-- Verificación: tiene que devolver 12.
SELECT COUNT(*) FROM silos;

CREATE TABLE sensores (
    id         SERIAL PRIMARY KEY,
    codigo     VARCHAR(10) UNIQUE NOT NULL,
    tipo       VARCHAR(15) NOT NULL,
    silo_id    INTEGER REFERENCES silos(id),   -- clave foránea (NULL = sin asignar)
    instalado  DATE
);

INSERT INTO sensores (codigo, tipo, silo_id, instalado) VALUES
('T-101', 'Temperatura', 1,  '2024-03-10'),
('N-101', 'Nivel',       1,  '2024-03-10'),
('T-102', 'Temperatura', 2,  '2024-03-12'),
('N-102', 'Nivel',       2,  '2024-03-12'),
('T-103', 'Temperatura', 3,  '2024-05-02'),
('T-201', 'Temperatura', 4,  '2023-11-20'),
('N-201', 'Nivel',       4,  '2023-11-20'),
('H-201', 'Humedad',     4,  '2025-02-14'),
('T-301', 'Temperatura', 7,  '2024-08-01'),
('N-301', 'Nivel',       7,  '2024-08-01'),
('T-302', 'Temperatura', 8,  '2025-01-15'),
('T-303', 'Temperatura', 9,  '2025-01-15'),
('T-401', 'Temperatura', 10, '2024-06-30'),
('N-401', 'Nivel',       10, '2024-06-30'),
('T-900', 'Temperatura', NULL, '2025-09-01'),   -- en depósito, sin asignar
('N-900', 'Nivel',       NULL, '2025-09-01');


-- Verificación:  tiene que devolver 16.
SELECT COUNT(*) FROM sensores;