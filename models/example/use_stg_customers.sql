{{config(materialized='view')}}

SELECT SUM(total_customers) AS SUM_of_CUST
FROM {{ref('stg_customers')}}