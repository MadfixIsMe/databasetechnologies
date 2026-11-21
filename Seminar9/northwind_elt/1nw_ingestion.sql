\encoding UTF8

DROP SCHEMA IF EXISTS bronze CASCADE;
CREATE SCHEMA bronze;

CREATE TABLE bronze.categories (
    category_id    INT PRIMARY KEY,
    category_name  VARCHAR(100),
    description    TEXT
);

CREATE TABLE bronze.suppliers (
    supplier_id    INT PRIMARY KEY,
    supplier_name  VARCHAR(200),
    contact_name   VARCHAR(100),
    address        VARCHAR(200),
    city           VARCHAR(100),
    postal_code    VARCHAR(20),
    country        VARCHAR(100),
    phone          VARCHAR(50)
);

CREATE TABLE bronze.products (
    product_id    INT PRIMARY KEY,
    product_name  VARCHAR(200),
    supplier_id   INT,
    category_id   INT,
    unit          VARCHAR(100),
    price         NUMERIC(10,2)
);

CREATE TABLE bronze.customers (
    customer_id    INT PRIMARY KEY,
    customer_name  VARCHAR(200),
    contact_name   VARCHAR(100),
    address        VARCHAR(200),
    city           VARCHAR(100),
    postal_code    VARCHAR(20),
    country        VARCHAR(100)
);

CREATE TABLE bronze.employees (
    employee_id  INT PRIMARY KEY,
    last_name    VARCHAR(100),
    first_name   VARCHAR(100),
    birth_date   DATE,
    photo        VARCHAR(100),
    notes        TEXT
);

CREATE TABLE bronze.shippers (
    shipper_id    INT PRIMARY KEY,
    shipper_name  VARCHAR(200),
    phone         VARCHAR(50)
);

CREATE TABLE bronze.orders (
    order_id     INT PRIMARY KEY,
    customer_id  INT,
    employee_id  INT,
    order_date   DATE,
    shipper_id   INT
);

CREATE TABLE bronze.order_details (
    order_detail_id  INT PRIMARY KEY,
    order_id         INT,
    product_id       INT,
    quantity         INT
);

BEGIN;

\COPY bronze.categories    FROM 'data/categories.csv'   WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.suppliers     FROM 'data/suppliers.csv'    WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.products      FROM 'data/products.csv'     WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.customers     FROM 'data/customers.csv'    WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.employees     FROM 'data/employees.csv'    WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.shippers      FROM 'data/shippers.csv'     WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.orders        FROM 'data/orders.csv'       WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');
\COPY bronze.order_details FROM 'data/orderdetails.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';', ENCODING 'UTF8');

COMMIT;