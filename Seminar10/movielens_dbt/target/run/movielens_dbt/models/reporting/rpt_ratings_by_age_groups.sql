
  create view "movielens"."public"."rpt_ratings_by_age_groups__dbt_tmp"
    
    
  as (
    SELECT u.age_group, COUNT(*) AS rating_count, ROUND(AVG(r.rating), 2) AS avg_rating, COUNT(DISTINCT r.user_id) AS user_count
FROM "movielens"."public"."fact_rating" r
JOIN "movielens"."public"."dim_user" u ON u.user_id = r.user_id
GROUP BY u.age_group
  );