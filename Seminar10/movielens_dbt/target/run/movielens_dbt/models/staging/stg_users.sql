
  create view "movielens"."public"."stg_users__dbt_tmp"
    
    
  as (
    SELECT id::INT AS id, age::INT AS age, TRIM(gender)::CHAR(1) AS gender, occupation_id::INT AS occupation_id, TRIM(zip_code)::VARCHAR(255)  AS zip_code
FROM "movielens"."bronze"."users"
  );