USE [movie_analytics_db];
    
    

    

    
    USE [movie_analytics_db];
    EXEC('
        create view "staging"."stg_ratings__dbt_tmp" as SELECT
    userId AS user_id,
    movieId AS movie_id,
    rating,
    timestamp
FROM raw.raw_ratings;
    ')

