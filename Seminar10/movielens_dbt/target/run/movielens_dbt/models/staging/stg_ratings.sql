
  create view "movielens"."public"."stg_ratings__dbt_tmp"
    
    
  as (
    SELECT id::INT AS id, user_id::INT AS user_id, movie_id::INT AS movie_id, rating::INT AS rating, rated_at::TIMESTAMP AS rated_at
FROM "movielens"."bronze"."ratings"
  );