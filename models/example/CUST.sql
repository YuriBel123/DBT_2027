{{ config(materialized='table') }}

SELECT * FROM {{ source('stg_cust','CUR_CUSTOMERS')}}
