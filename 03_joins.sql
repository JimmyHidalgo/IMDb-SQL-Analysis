
CREATE TABLE IF NOT EXISTS title_ratings (
    tconst VARCHAR(20) PRIMARY KEY,
    averageRating NUMERIC(3,1),
    numVotes INTEGER
);

-- Verificar cantidad de registros de ratings
SELECT COUNT(*) AS total_registros
FROM title_ratings;

-- Unir títulos con sus calificaciones

SELECT
    b.primaryTitle,
    b.titleType,
    r.averageRating,
    r.numVotes
FROM title_basics b
INNER JOIN title_ratings r
    ON b.tconst = r.tconst
LIMIT 20;

-- Películas con rating superior a 8 y más de 100.000 votos

SELECT
    b.primaryTitle,
    b.startYear,
    r.averageRating,
    r.numVotes
FROM title_basics b
INNER JOIN title_ratings r
    ON b.tconst = r.tconst
WHERE b.titleType = 'movie'
    AND r.averageRating > 8
    AND r.numVotes > 100000
ORDER BY r.averageRating DESC
LIMIT 20;

-- LEFT JOIN: mostrar todos los títulos, tengan rating o no

SELECT
    b.primaryTitle,
    b.titleType,
    r.averageRating,
    r.numVotes
FROM title_basics b
LEFT JOIN title_ratings r
    ON b.tconst = r.tconst
LIMIT 20;

-- Identificar títulos que no tienen calificación asociada

SELECT
    b.primaryTitle,
    b.titleType,
    b.startYear
FROM title_basics b
LEFT JOIN title_ratings r
    ON b.tconst = r.tconst
WHERE r.tconst IS NULL
LIMIT 20;

-- Analizar títulos con y sin calificación

SELECT
    COUNT(*) AS total_titulos,
    COUNT(r.tconst) AS titulos_con_rating,
    COUNT(*) - COUNT(r.tconst) AS titulos_sin_rating
FROM title_basics b
LEFT JOIN title_ratings r
    ON b.tconst = r.tconst;

-- Análisis de películas con calificación y cantidad de votos

SELECT
    b.primaryTitle,
    b.startYear,
    r.averageRating,
    r.numVotes
FROM title_basics b
INNER JOIN title_ratings r
    ON b.tconst = r.tconst
WHERE b.titleType = 'movie'
ORDER BY r.numVotes DESC
LIMIT 20;