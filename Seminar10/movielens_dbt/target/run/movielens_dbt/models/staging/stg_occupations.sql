
  create view "movielens"."public"."stg_occupations__dbt_tmp"
    
    
  as (
    SELECT id::INT AS id, TRIM(name)::VARCHAR(255) AS name
FROM "movielens"."bronze"."occupations"
  );