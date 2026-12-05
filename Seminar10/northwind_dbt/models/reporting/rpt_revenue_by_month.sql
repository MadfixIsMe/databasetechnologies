SELECT DATE_TRUNC('month', d.full_date)::DATE AS order_month, COUNT(DISTINCT f.order_id) AS order_count, SUM(f.total_amount) AS total_revenue
FROM {{ ref('fact_orderdetails') }} f
JOIN {{ ref('dim_date') }} d ON d.date_id = f.date_id
GROUP BY 1