
  create view "movielens"."public"."stg_genres_movies__dbt_tmp"
    
    
  as (
    SELECT id::INT AS id, movie_id::INT  AS movie_id, genre_id::INT  AS genre_id
FROM "movielens"."bronze"."genres_movies"
  );