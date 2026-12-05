SELECT orderid::INT AS order_id, customerid::INT AS customer_id, employeeid::INT AS employee_id, shipperid::INT AS shipper_id, orderdate::TIMESTAMP AS order_date
FROM {{ source('bronze', 'orders') }}