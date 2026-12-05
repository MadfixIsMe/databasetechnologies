{{ config(indexes=[{'columns': ['order_id']}, {'columns': ['product_id']}, {'columns': ['customer_id']}, {'columns': ['employee_id']}, {'columns': ['shipper_id']}, {'columns': ['date_id']}]) }}

SELECT od.order_detail_id, od.order_id, o.customer_id, o.employee_id, o.shipper_id, dp.product_id, TO_CHAR(o.order_date, 'YYYYMMDD')::INT AS date_id, od.quantity, dp.price AS unit_price, ROUND(od.quantity * dp.price, 2) AS total_amount
FROM {{ ref('stg_orderdetails') }} od
JOIN {{ ref('stg_orders') }} o ON o.order_id = od.order_id
JOIN {{ ref('dim_products') }} dp ON dp.product_id = od.product_id