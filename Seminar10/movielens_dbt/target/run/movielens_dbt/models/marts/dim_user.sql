
  
    

  create  table "movielens"."public"."dim_user__dbt_tmp"
  
  
    as
  
  (
    SELECT u.id AS user_id, u.gender, u.zip_code, COALESCE(a.name, 'unknown') AS age_group, COALESCE(o.name, 'unknown') AS occupation
FROM "movielens"."public"."stg_users" u
LEFT JOIN "movielens"."public"."stg_age_group" a   ON a.id = u.age
LEFT JOIN "movielens"."public"."stg_occupations" o ON o.id = u.occupation_id
  );
  