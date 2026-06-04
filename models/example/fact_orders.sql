{{config(materialized='table')}}


with customers AS(
    SELECT * FROM {{source('snowflake_raw','CUSTOMERS')}}
),

orders as (
    SELECT * FROM {{source('snowflake_raw','ORDERS')}}
)
SELECT 
    -- Primary Key for this Mar
    orders.ORDERID AS order_id,
    -- Foreign Keys
    orders.CUSTOMERID as customer_id,
    orders.EMPLOYEEID AS employee_id,
    orders.STOREID AS store_id,

    customers.FIRSTNAME AS first_name,
    customers.LASTNAME AS last_name,
    customers.EMAIL AS email,
    customers.CITY AS city,
    customers.STATE AS state,
    orders.STATUS AS order_status,
    orders.ORDERDATE AS order_date,

    orders.UPDATED_AT AS order_updated_at,
    customers.UPDATED_AT AS customer_updated_at
FROM orders
    LEFT JOIN customers
    ON orders.CUSTOMERID=customers.CUSTOMERID
