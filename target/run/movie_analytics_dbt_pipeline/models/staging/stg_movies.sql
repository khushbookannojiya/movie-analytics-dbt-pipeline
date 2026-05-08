USE [movie_analytics_db];
    
    

    

    
    USE [movie_analytics_db];
    EXEC('
        create view "staging"."stg_movies__dbt_tmp" as SELECT
    movieId AS movie_id,
    title,
    genres
FROM raw.raw_movies;
    ')

