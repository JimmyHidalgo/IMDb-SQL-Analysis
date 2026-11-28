-- Proyecto SQL II - Exploración de Datos
-- Base de datos: proyecto_sql
-- Motor: PostgreSQL
-- Dataset: IMDb title.basics
-- Registros cargados: 13.005.213

-- Verificar base de datos actual
SELECT current_database();

-- Verificar versión de PostgreSQL
SELECT version();

-- Verificar fecha y hora del servidor
SELECT NOW();


-- Creación de tabla: title_basics

CREATE TABLE IF NOT EXISTS title_basics (
    tconst VARCHAR(20) PRIMARY KEY,
    titleType VARCHAR(50),
    primaryTitle TEXT,
    originalTitle TEXT,
    isAdult INTEGER,
    startYear INTEGER,
    endYear INTEGER,
    runtimeMinutes INTEGER,
    genres TEXT
);

-- La tabla fue importada mediante PostgreSQL (psql).
-- Dataset utilizado: IMDb title.basics
-- Total de registros cargados: 13.005.213


-- Exploración general de los datos

-- Visualizar los primeros 5 registros
SELECT *
FROM title_basics
LIMIT 5;

-- Cantidad total de registros
SELECT COUNT(*) AS total_registros
FROM title_basics;

-- Revisar registros de la tabla
SELECT *
FROM title_basics
LIMIT 10;


-- Exploración de la calidad de los datos

-- Revisar títulos sin nombre
SELECT COUNT(*) AS titulos_sin_nombre
FROM title_basics
WHERE primaryTitle IS NULL;


-- Distribución de títulos según tipo
SELECT titleType, COUNT(*) AS cantidad
FROM title_basics
GROUP BY titleType
ORDER BY cantidad DESC;


-- Exploración de variables

-- Identificar rango de años registrados
SELECT
    MIN(startYear) AS anio_minimo,
    MAX(startYear) AS anio_maximo
FROM title_basics;


-- Explorar géneros más frecuentes
SELECT genres, COUNT(*) AS cantidad
FROM title_basics
WHERE genres IS NOT NULL
GROUP BY genres
ORDER BY cantidad DESC
LIMIT 20;


-- Analizar distribución de contenido para adultos
SELECT isAdult, COUNT(*) AS cantidad
FROM title_basics
GROUP BY isAdult
ORDER BY cantidad DESC;


-- Analizar estadísticas generales de duración
SELECT
    MIN(runtimeMinutes) AS duracion_minima,
    MAX(runtimeMinutes) AS duracion_maxima,
    AVG(runtimeMinutes) AS duracion_promedio
FROM title_basics
WHERE runtimeMinutes IS NOT NULL;