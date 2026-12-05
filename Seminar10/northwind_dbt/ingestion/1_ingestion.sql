\encoding UTF8

DROP SCHEMA IF EXISTS bronze CASCADE;
CREATE SCHEMA bronze;

CREATE TABLE bronze.categories (categoryid INTEGER PRIMARY KEY, categoryname VARCHAR(255), description TEXT);
CREATE TABLE bronze.customers (customerid INTEGER PRIMARY KEY, customername VARCHAR(255), contactname VARCHAR(255), address VARCHAR(255), city VARCHAR(255), postalcode VARCHAR(50), country VARCHAR(255));
CREATE TABLE bronze.employees (employeeid INTEGER PRIMARY KEY, lastname VARCHAR(255), firstname VARCHAR(255), birthdate TIMESTAMP, photo VARCHAR(255), notes TEXT);
CREATE TABLE bronze.shippers (shipperid INTEGER PRIMARY KEY, shippername VARCHAR(255), phone VARCHAR(50));
CREATE TABLE bronze.suppliers (supplierid INTEGER PRIMARY KEY, suppliername VARCHAR(255), contactname VARCHAR(255), address VARCHAR(255), city VARCHAR(255), postalcode VARCHAR(50), country VARCHAR(255), phone VARCHAR(50));
CREATE TABLE bronze.products (productid INTEGER PRIMARY KEY, productname VARCHAR(255), supplierid INTEGER, categoryid INTEGER, unit VARCHAR(255), price NUMERIC(10,2));
CREATE TABLE bronze.orders (orderid INTEGER PRIMARY KEY, customerid INTEGER, employeeid INTEGER, orderdate TIMESTAMP, shipperid INTEGER);
CREATE TABLE bronze.orderdetails (orderdetailid INTEGER PRIMARY KEY, orderid INTEGER, productid INTEGER, quantity INTEGER);

BEGIN;

\COPY bronze.categories FROM 'data/categories.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';');
\COPY bronze.customers FROM 'data/customers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';');
\COPY bronze.employees FROM 'data/employees.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';');
\COPY bronze.shippers FROM 'data/shippers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';');
\COPY bronze.suppliers FROM 'data/suppliers.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';');
\COPY bronze.products FROM 'data/products.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';');
\COPY bronze.orders FROM 'data/orders.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';');
\COPY bronze.orderdetails FROM 'data/orderdetails.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';');

COMMIT;