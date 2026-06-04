{{ config(
    materialized='table'
) }}

SELECT 
    "Country" AS country,
    COUNT("Customer Id") AS total_customers
FROM {{ source('s3_raw_data', 'customers') }}
GROUP BY country
ORDER BY total_customers DESC