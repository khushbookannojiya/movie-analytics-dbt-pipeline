WITH ratings AS (
    SELECT *
    FROM "movie_analytics_db"."staging"."stg_ratings"
),

movies AS (
    SELECT *
    FROM "movie_analytics_db"."staging"."stg_movies"
)

SELECT
    m.movie_id,
    m.title,
    m.genres,
    COUNT(r.rating) AS total_ratings,
    AVG(CAST(r.rating AS FLOAT)) AS avg_rating
FROM movies m
LEFT JOIN ratings r
    ON m.movie_id = r.movie_id
GROUP BY
    m.movie_id,
    m.title,
    m.genres