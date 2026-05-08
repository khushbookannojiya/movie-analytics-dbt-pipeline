USE [movie_analytics_db];
    
    

    

    
    USE [movie_analytics_db];
    EXEC('
        create view "staging"."stg_tags__dbt_tmp" as SELECT
    userId AS user_id,
    movieId AS movie_id,
    tag,
    timestamp
FROM raw.raw_tags;
    ')

