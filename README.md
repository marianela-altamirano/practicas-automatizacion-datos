# Prácticas de automatización y datos

## Descripción

Ejercicios de mi formación en automatización industrial y datos: SQL, Python y PLC.

Las prácticas giran en torno a un caso común, una planta de acopio de granos,
y cada carpeta reúne los ejercicios de una herramienta.
Los proyectos completos están en repositorios aparte (ver mi perfil).

## Contenidos

| Carpeta | Tema | Estado |
|---|---|---|
| [`sql/`](sql/) | Consultas SQL con PostgreSQL | En curso |

### sql/

| Archivo | Tema |
|---|---|
| `00_setup_tabla_silos.sql` | Crea y carga las tablas `silos` (12 filas) y `sensores` (16 filas, relacionadas por clave foránea) |
| `01_select_where_orderby.sql` | SELECT, WHERE, ORDER BY, LIMIT, LIKE, IN |
| `02_null_distinct.sql` | NULL, IS NULL, COALESCE, expresiones, DISTINCT |
| `03_logica_null_y_expresiones.sql` | Lógica de tres valores con NULL, BETWEEN, concatenación, porcentajes |
| `04_joins.sql` | INNER, LEFT, FULL y self-join; anti-join; filtros en ON vs WHERE |
| `05_agregacion.sql` | COUNT, SUM, AVG, GROUP BY, HAVING, STRING_AGG; conteos con ceros y fan-out |

**Ejecución:**

1. Crear una base de datos en PostgreSQL (por ejemplo `practica`).
2. Ejecutar `sql/00_setup_tabla_silos.sql` completo.
3. Ejecutar las prácticas en orden.

## Tecnologías

PostgreSQL 18 · DBeaver · SQL

## Autora

Marianela Altamirano — Estudiante de Ingeniería en Sistemas de Información, UTN FRRo.
