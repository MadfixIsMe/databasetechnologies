
  create view "movielens"."public"."rpt_rating_by_month__dbt_tmp"
    
    
  as (
    SELECT DATE_TRUNC('month', d.full_date)::DATE AS rating_month, COUNT(*) AS rating_count, ROUND(AVG(r.rating), 2) AS avg_rating, COUNT(DISTINCT r.user_id) AS active_users
FROM "movielens"."public"."fact_rating" r
JOIN "movielens"."public"."dim_date" d ON d.date_id = r.date_id
GROUP BY 1
  );