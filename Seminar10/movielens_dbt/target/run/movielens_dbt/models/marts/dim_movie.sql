
  
    

  create  table "movielens"."public"."dim_movie__dbt_tmp"
  
  
    as
  
  (
    SELECT m.id AS movie_id, m.title, m.release_year, STRING_AGG(g.name, ', ' ORDER BY g.name) AS genres
FROM "movielens"."public"."stg_movies" m
LEFT JOIN "movielens"."public"."stg_genres_movies" gm ON gm.movie_id = m.id
LEFT JOIN "movielens"."public"."stg_genres" g ON g.id = gm.genre_id
GROUP BY m.id, m.title, m.release_year
  );
  