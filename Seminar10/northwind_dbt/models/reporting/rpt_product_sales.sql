SELECT p.product_name, c.category_name, SUM(f.quantity) AS total_quantity, SUM(f.total_amount) AS total_revenue
FROM {{ ref('fact_orderdetails') }} f
JOIN {{ ref('dim_products') }} p ON p.product_id = f.product_id
JOIN {{ ref('dim_categories') }} c ON c.category_id = p.category_id
GROUP BY p.product_name, c.category_name