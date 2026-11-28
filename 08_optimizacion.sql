-- 1. Analizar plan de ejecucion

EXPLAIN
SELECT
    primaryTitle,
    averageRating,
    numVotes
FROM peliculas_con_rating
WHERE averageRating > 8
ORDER BY averageRating DESC;


-- 2. Crear indice sobre tabla fisica

CREATE INDEX idx_rating
ON title_ratings (averageRating);


-- 3. Comparar consultas

EXPLAIN ANALYZE
SELECT
    primaryTitle,
    averageRating,
    numVotes
FROM peliculas_con_rating
WHERE averageRating > 8
ORDER BY averageRating DESC;


-- 4. Optimizar filtro

CREATE INDEX idx_anio
ON title_basics (startYear);


EXPLAIN
SELECT
    primaryTitle,
    startYear,
    averageRating
FROM peliculas_con_rating
WHERE startYear = 2020;


-- 5. Analizar optimizacion de JOIN

EXPLAIN ANALYZE
SELECT
    b.primaryTitle,
    r.averageRating,
    r.numVotes
FROM title_basics b
INNER JOIN title_ratings r
    ON b.tconst = r.tconst
WHERE r.averageRating > 8;