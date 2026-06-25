use warehouse compute_wh;

create database raw;
create database analytics;

create schema raw.jaffle_shop;
create schema raw.stripe;

CREATE OR REPLACE TABLE RAW.JAFFLE_SHOP.CUSTOMERS 
(
    ID INTEGER,
    FIRST_NAME VARCHAR,
    LAST_NAME VARCHAR
);

INSERT INTO RAW.JAFFLE_SHOP.CUSTOMERS
(ID, FIRST_NAME, LAST_NAME)
VALUES
(1, 'John', 'Smith'),
(2, 'Emily', 'Johnson'),
(3, 'Michael', 'Brown'),
(4, 'Sarah', 'Davis'),
(5, 'David', 'Wilson'),
(6, 'Jessica', 'Miller'),
(7, 'Daniel', 'Moore'),
(8, 'Olivia', 'Taylor'),
(9, 'James', 'Anderson'),
(10, 'Sophia', 'Thomas');

SELECT * FROM RAW.JAFFLE_SHOP.CUSTOMERS;

CREATE OR REPLACE TABLE RAW.JAFFLE_SHOP.ORDERS
(
    ID INTEGER,
    USER_ID INTEGER,
    ORDER_DATE DATE,
    STATUS VARCHAR,
    _ETL_LOADED_AT TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO RAW.JAFFLE_SHOP.ORDERS
(ID, USER_ID, ORDER_DATE, STATUS)
VALUES
(1001, 1, '2025-01-05', 'completed'),
(1002, 2, '2025-01-07', 'completed'),
(1003, 1, '2025-01-10', 'shipped'),
(1004, 3, '2025-01-12', 'completed'),
(1005, 4, '2025-01-15', 'returned'),
(1006, 5, '2025-01-18', 'completed'),
(1007, 6, '2025-01-20', 'processing'),
(1008, 7, '2025-01-22', 'completed'),
(1009, 8, '2025-01-25', 'cancelled'),
(1010, 9, '2025-01-27', 'completed'),
(1011, 10, '2025-02-01', 'completed'),
(1012, 2, '2025-02-03', 'shipped'),
(1013, 3, '2025-02-05', 'completed'),
(1014, 5, '2025-02-08', 'processing'),
(1015, 8, '2025-02-10', 'completed');

SELECT * FROM RAW.JAFFLE_SHOP.ORDERS;

CREATE OR REPLACE TABLE RAW.STRIPE.PAYMENT 
(
    ID INTEGER,
    ORDERID INTEGER,
    PAYMENTMETHOD VARCHAR,
    STATUS VARCHAR,
    AMOUNT INTEGER,
    CREATED DATE,
    _BATCHED_AT TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO RAW.STRIPE.PAYMENT
(ID, ORDERID, PAYMENTMETHOD, STATUS, AMOUNT, CREATED)
VALUES
(5001, 1001, 'credit_card', 'success', 12000, '2025-01-05'),
(5002, 1002, 'paypal', 'success', 8500, '2025-01-07'),
(5003, 1003, 'credit_card', 'success', 15000, '2025-01-10'),
(5004, 1004, 'debit_card', 'success', 9500, '2025-01-12'),
(5005, 1005, 'credit_card', 'refunded', 11000, '2025-01-15'),
(5006, 1006, 'paypal', 'success', 22000, '2025-01-18'),
(5007, 1007, 'bank_transfer', 'pending', 17500, '2025-01-20'),
(5008, 1008, 'credit_card', 'success', 13000, '2025-01-22'),
(5009, 1009, 'paypal', 'failed', 7000, '2025-01-25'),
(5010, 1010, 'credit_card', 'success', 14500, '2025-01-27'),
(5011, 1011, 'debit_card', 'success', 19000, '2025-02-01'),
(5012, 1012, 'credit_card', 'success', 12500, '2025-02-03'),
(5013, 1013, 'paypal', 'success', 21000, '2025-02-05'),
(5014, 1014, 'bank_transfer', 'pending', 16000, '2025-02-08'),
(5015, 1015, 'credit_card', 'success', 25000, '2025-02-10');

SELECT * FROM RAW.STRIPE.PAYMENT;

SELECT COUNT(*) AS customer_count FROM RAW.JAFFLE_SHOP.CUSTOMERS;

SELECT COUNT(*) AS order_count FROM RAW.JAFFLE_SHOP.ORDERS;

SELECT COUNT(*) AS payment_count FROM RAW.STRIPE.PAYMENT;

SELECT
    CURRENT_ORGANIZATION_NAME() AS ORG_NAME,
    CURRENT_ACCOUNT_NAME() AS ACCOUNT_NAME,
    CURRENT_REGION() AS REGION;

    SELECT *
FROM ANALYTICS.DBT_NDUDHANE.DIM_CUSTOMERS;

SHOW VIEWS IN SCHEMA ANALYTICS.DBT_NDUDHANE;

SHOW TABLES IN SCHEMA ANALYTICS.DBT_NDUDHANE;
