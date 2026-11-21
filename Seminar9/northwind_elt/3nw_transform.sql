
\encoding UTF8

DROP SCHEMA IF EXISTS gold CASCADE;
CREATE SCHEMA gold;

CREATE TABLE gold.dim_date (
    date_id      INT PRIMARY KEY,  
    full_date    DATE NOT NULL,
    day          INT NOT NULL,
    month        INT NOT NULL,
    month_name   VARCHAR(20) NOT NULL,
    quarter      INT NOT NULL,
    year         INT NOT NULL,
    day_of_week  INT NOT NULL,         
    day_name     VARCHAR(20) NOT NULL
);

CREATE TABLE gold.dim_customer (
    customer_id    INT PRIMARY KEY,
    customer_name  VARCHAR(200),
    contact_name   VARCHAR(100),
    address        VARCHAR(200),
    city           VARCHAR(100),
    postal_code    VARCHAR(20),
    country        VARCHAR(100)
);

CREATE TABLE gold.dim_employee (
    employee_id  INT PRIMARY KEY,
    first_name   VARCHAR(100),
    last_name    VARCHAR(100),
    full_name    VARCHAR(250),
    birth_date   DATE
);

CREATE TABLE gold.dim_shipper (
    shipper_id    INT PRIMARY KEY,
    shipper_name  VARCHAR(200),
    phone         VARCHAR(50)
);

CREATE TABLE gold.dim_product (
    product_id        INT PRIMARY KEY,
    product_name      VARCHAR(200),
    unit              VARCHAR(100),
    category_id       INT,
    category_name     VARCHAR(100),
    category_desc     TEXT,
    supplier_id       INT,
    supplier_name     VARCHAR(200),
    supplier_city     VARCHAR(100),
    supplier_country  VARCHAR(100)
);

CREATE TABLE gold.fact_order_details (
    order_detail_id  INT PRIMARY KEY,
    order_id         INT NOT NULL,
    product_id       INT NOT NULL REFERENCES gold.dim_product(product_id),
    customer_id      INT NOT NULL REFERENCES gold.dim_customer(customer_id),
    employee_id      INT NOT NULL REFERENCES gold.dim_employee(employee_id),
    shipper_id       INT NOT NULL REFERENCES gold.dim_shipper(shipper_id),
    date_id          INT NOT NULL REFERENCES gold.dim_date(date_id),
    quantity         INT NOT NULL,
    unit_price       NUMERIC(10,2) NOT NULL,
    total_price      NUMERIC(12,2) NOT NULL 
);

CREATE INDEX ON gold.fact_order_details(product_id);
CREATE INDEX ON gold.fact_order_details(customer_id);
CREATE INDEX ON gold.fact_order_details(employee_id);
CREATE INDEX ON gold.fact_order_details(shipper_id);
CREATE INDEX ON gold.fact_order_details(date_id);

BEGIN;

INSERT INTO gold.dim_date
SELECT DISTINCT
    TO_CHAR(order_date, 'YYYYMMDD')::INT,
    order_date,
    EXTRACT(DAY     FROM order_date)::INT,
    EXTRACT(MONTH   FROM order_date)::INT,
    TRIM(TO_CHAR(order_date, 'Month')),
    EXTRACT(QUARTER FROM order_date)::INT,
    EXTRACT(YEAR    FROM order_date)::INT,
    EXTRACT(ISODOW  FROM order_date)::INT,
    TRIM(TO_CHAR(order_date, 'Day'))
FROM silver.orders
WHERE order_date IS NOT NULL;

INSERT INTO gold.dim_customer
SELECT customer_id, customer_name, contact_name, address, city, postal_code, country
FROM silver.customers;

INSERT INTO gold.dim_employee
SELECT employee_id, first_name, last_name, first_name || ' ' || last_name, birth_date
FROM silver.employees;

INSERT INTO gold.dim_shipper
SELECT shipper_id, shipper_name, phone
FROM silver.shippers;

INSERT INTO gold.dim_product
SELECT p.product_id, p.product_name, p.unit,
       c.category_id, c.category_name, c.description,
       s.supplier_id, s.supplier_name, s.city, s.country
FROM silver.products p
LEFT JOIN silver.categories c ON c.category_id = p.category_id
LEFT JOIN silver.suppliers  s ON s.supplier_id = p.supplier_id;

INSERT INTO gold.fact_order_details
SELECT od.order_detail_id, od.order_id, od.product_id,
       o.customer_id, o.employee_id, o.shipper_id,
       TO_CHAR(o.order_date, 'YYYYMMDD')::INT,
       od.quantity, p.price,
       ROUND(od.quantity * p.price, 2)
FROM silver.order_details od
JOIN silver.orders   o ON o.order_id   = od.order_id
JOIN silver.products p ON p.product_id = od.product_id;

COMMIT;