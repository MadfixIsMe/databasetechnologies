
  
    

  create  table "movielens"."public"."dim_time__dbt_tmp"
  
  
    as
  
  (
    SELECT DISTINCT TO_CHAR(rated_at, 'HH24MISS')::INT AS time_id, EXTRACT(HOUR FROM rated_at)::INT AS hour, EXTRACT(MINUTE FROM rated_at)::INT AS minute, EXTRACT(SECOND FROM rated_at)::INT AS second, CASE WHEN EXTRACT(HOUR FROM rated_at) < 12 THEN 'AM' ELSE 'PM' END AS am_pm
FROM "movielens"."public"."stg_ratings"
  );
  