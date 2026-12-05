SELECT c.country, COUNT(DISTINCT f.order_id) AS order_count, SUM(f.total_amount) AS total_revenue
FROM {{ ref('fact_orderdetails') }} f
JOIN {{ ref('dim_customers') }} c ON c.customer_id = f.customer_id
GROUP BY c.country