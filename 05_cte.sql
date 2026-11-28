-- Proyecto SQL II - CTE
-- Dataset: IMDb
-- Identificar películas con rating superior a 8

WITH peliculas_bien_calificadas AS (
    SELECT
        primaryTitle,
        startYear,
        averageRating,
        numVotes
    FROM peliculas_con_rating
    WHERE averageRating > 8
)

SELECT *
FROM peliculas_bien_calificadas
ORDER BY averageRating DESC
LIMIT 20;


-- Películas bien calificadas y populares

WITH peliculas_bien_calificadas AS (
    SELECT
        primaryTitle,
        startYear,
        averageRating,
        numVotes
    FROM peliculas_con_rating
    WHERE averageRating > 8
)

SELECT *
FROM peliculas_bien_calificadas
WHERE numVotes > 100000
ORDER BY numVotes DESC
LIMIT 20;

-- Cantidad de películas por año usando CTE

WITH peliculas_por_anio AS (
    SELECT
        startYear,
        COUNT(*) AS cantidad_peliculas
    FROM title_basics
    WHERE titleType = 'movie'
        AND startYear IS NOT NULL
    GROUP BY startYear
)

SELECT *
FROM peliculas_por_anio
ORDER BY startYear DESC
LIMIT 20;

-- CTE encadenadas

WITH peliculas_por_anio AS (
    SELECT
        startYear,
        COUNT(*) AS cantidad_peliculas
    FROM title_basics
    WHERE titleType = 'movie'
        AND startYear IS NOT NULL
    GROUP BY startYear
),

anios_con_muchas_peliculas AS (
    SELECT *
    FROM peliculas_por_anio
    WHERE cantidad_peliculas > 1000
)

SELECT *
FROM anios_con_muchas_peliculas
ORDER BY cantidad_peliculas DESC
LIMIT 20;