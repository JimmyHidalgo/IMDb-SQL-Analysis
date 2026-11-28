--¿Que peliculas combinan una alta calificacion con una calidad significativa de votos?
SELECT
    primaryTitle,
    startYear,
    averageRating,
    numVotes
FROM peliculas_con_rating
WHERE averageRating >= 8
    AND numVotes > 100000
ORDER BY averageRating DESC, numVotes DESC
LIMIT 20;

--¿Cómo evolucionó la cantidad de películas producidas a lo largo del tiempo?

SELECT
    startYear,
    COUNT(*) AS cantidad_peliculas
FROM title_basics
WHERE titleType = 'movie'
    AND startYear IS NOT NULL
GROUP BY startYear
ORDER BY startYear;

--¿Cómo evolucionó la calificación promedio de las películas a lo largo del tiempo?
SELECT
    startYear,
    ROUND(AVG(averageRating), 2) AS rating_promedio,
    COUNT(*) AS cantidad_peliculas
FROM peliculas_con_rating
WHERE startYear IS NOT NULL
GROUP BY startYear
HAVING COUNT(*) >= 100
ORDER BY startYear;

--¿Cuáles fueron los años con mayor cantidad de películas registradas?
SELECT
    startYear,
    ROUND(AVG(averageRating), 2) AS rating_promedio,
    COUNT(*) AS cantidad_peliculas
FROM peliculas_con_rating
WHERE startYear IS NOT NULL
GROUP BY startYear
HAVING COUNT(*) >= 100
ORDER BY startYear;

--¿Qué películas destacaron en términos de rating dentro de cada año?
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
        AND numVotes >= 50000
)

SELECT *
FROM ranking_peliculas
WHERE ranking <= 3
ORDER BY startYear DESC, ranking;

