--Numerar peliculas de menor a mayor rating
SELECT
    primaryTitle,
    startYear,
    averageRating,
    numVotes,
    ROW_NUMBER() OVER (
        ORDER BY averageRating ASC
    ) AS numero_fila
FROM peliculas_con_rating
ORDER BY averageRating ASC
LIMIT 20;

--Rankear las películas por rating dentro de cada año.

SELECT
    primaryTitle,
    startYear,
    averageRating,
    RANK() OVER (
        PARTITION BY startYear
        ORDER BY averageRating DESC
    ) AS ranking_anual
FROM peliculas_con_rating
WHERE startYear IS NOT NULL
ORDER BY startYear DESC, ranking_anual;

--Identificar las 3 películas mejor calificadas de cada año.

WITH ranking_peliculas AS (
    SELECT
        primaryTitle,
        startYear,
        averageRating,
        numVotes,
        ROW_NUMBER() OVER (
            PARTITION BY startYear
            ORDER BY averageRating DESC, numVotes DESC
        ) AS ranking
    FROM peliculas_con_rating
    WHERE startYear IS NOT NULL
)

SELECT *
FROM ranking_peliculas
WHERE ranking <= 3
ORDER BY startYear DESC, ranking;

--Mostrar cada pelicula junto al rating promedio de su año.
SELECT
    primaryTitle,
    startYear,
    averageRating,
    AVG(averageRating) OVER (
        PARTITION BY startYear
    ) AS promedio_anual
FROM peliculas_con_rating
WHERE startYear IS NOT NULL
ORDER BY startYear DESC;

--Analizar cuanto se desvia una pelicula del promedio de su año.
SELECT
    primaryTitle,
    startYear,
    averageRating,
    AVG(averageRating) OVER (
        PARTITION BY startYear
    ) AS promedio_anual,
    averageRating - AVG(averageRating) OVER (
        PARTITION BY startYear
    ) AS diferencia
FROM peliculas_con_rating
WHERE startYear IS NOT NULL
ORDER BY diferencia DESC;