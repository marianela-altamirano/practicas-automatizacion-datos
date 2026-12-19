-- 00_setup_tabla_silos.sql
-- Crea y carga la tabla silos de una planta de acopio de granos.
-- Se puede ejecutar completo las veces que haga falta: borra la tabla y la vuelve a crear.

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
