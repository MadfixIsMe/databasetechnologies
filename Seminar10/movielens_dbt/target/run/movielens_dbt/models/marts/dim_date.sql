
  
    

  create  table "movielens"."public"."dim_date__dbt_tmp"
  
  
    as
  
  (
    SELECT DISTINCT TO_CHAR(rated_at, 'YYYYMMDD')::INT AS date_id, rated_at::DATE AS full_date, EXTRACT(DAY FROM rated_at)::INT AS day, EXTRACT(MONTH FROM rated_at)::INT AS month, TRIM(TO_CHAR(rated_at, 'Month')) AS month_name, EXTRACT(QUARTER FROM rated_at)::INT AS quarter, EXTRACT(YEAR FROM rated_at)::INT AS year, EXTRACT(ISODOW FROM rated_at)::INT AS day_of_week, TRIM(TO_CHAR(rated_at, 'Day')) AS day_name
FROM "movielens"."public"."stg_ratings"
  );
  