
  
    

  create  table "movielens"."public"."fact_rating__dbt_tmp"
  
  
    as
  
  (
    SELECT r.id AS rating_id, du.user_id, dm.movie_id, TO_CHAR(r.rated_at, 'YYYYMMDD')::INT AS date_id, TO_CHAR(r.rated_at, 'HH24MISS')::INT AS time_id, r.rating, COUNT(*) OVER (PARTITION BY r.movie_id)::INT AS rating_count, (r.rating * 100 / 5)::INT AS rating_percentage
FROM "movielens"."public"."stg_ratings" r
JOIN "movielens"."public"."dim_user" du ON du.user_id = r.user_id
JOIN "movielens"."public"."dim_movie" dm ON dm.movie_id = r.movie_id
  );
  