
  
    USE [movie_analytics_db];
    USE [movie_analytics_db];
    
    

    

    
    USE [movie_analytics_db];
    EXEC('
        create view "staging"."fct_movie_ratings__dbt_tmp__dbt_tmp_vw" as WITH ratings AS (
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
    m.genres;
    ')

EXEC('
            SELECT * INTO "movie_analytics_db"."staging"."fct_movie_ratings__dbt_tmp" FROM "movie_analytics_db"."staging"."fct_movie_ratings__dbt_tmp__dbt_tmp_vw" 
    OPTION (LABEL = ''dbt-sqlserver'');

        ')

    
    EXEC('DROP VIEW IF EXISTS staging.fct_movie_ratings__dbt_tmp__dbt_tmp_vw')



    
    use [movie_analytics_db];
    if EXISTS (
        SELECT *
        FROM sys.indexes with (nolock)
        WHERE name = 'staging_fct_movie_ratings__dbt_tmp_cci'
        AND object_id=object_id('staging_fct_movie_ratings__dbt_tmp')
    )
    DROP index "staging"."fct_movie_ratings__dbt_tmp".staging_fct_movie_ratings__dbt_tmp_cci
    CREATE CLUSTERED COLUMNSTORE INDEX staging_fct_movie_ratings__dbt_tmp_cci
    ON "staging"."fct_movie_ratings__dbt_tmp"

   


  