
  create view "movielens"."public"."rpt_movie_ratings__dbt_tmp"
    
    
  as (
    SELECT m.movie_id, m.title, m.genres, COUNT(*) AS rating_count, ROUND(AVG(r.rating), 2) AS avg_rating
FROM "movielens"."public"."fact_rating" r
JOIN "movielens"."public"."dim_movie" m ON m.movie_id = r.movie_id
GROUP BY m.movie_id, m.title, m.genres
  );