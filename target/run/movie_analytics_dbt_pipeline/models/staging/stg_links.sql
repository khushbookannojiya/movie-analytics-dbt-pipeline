USE [movie_analytics_db];
    
    

    

    
    USE [movie_analytics_db];
    EXEC('
        create view "staging"."stg_links__dbt_tmp" as SELECT
    movieId AS movie_id,
    imdbId AS imdb_id,
    tmdbId AS tmdb_id
FROM raw.raw_links;
    ')

