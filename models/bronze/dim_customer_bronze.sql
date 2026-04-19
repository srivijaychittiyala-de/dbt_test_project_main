{{
  config(
    materialized = 'table',
    database = 'DBT_DEV_DB',
    schema = 'BRONZE'
    )

    
}}

with source as (
        select * from {{ source('dbt_dev_schema', 'dim_customer') }}
  ),
  renamed as (
      select
        {{ adapter.quote("CUSTOMER_SK") }},
        {{ adapter.quote("CUSTOMER_CODE") }},
        {{ adapter.quote("FIRST_NAME") }},
        {{ adapter.quote("LAST_NAME") }},
        {{ adapter.quote("GENDER") }},
        {{ adapter.quote("EMAIL") }},
        {{ adapter.quote("PHONE") }},
        {{ adapter.quote("LOYALTY_TIER") }},
        {{ adapter.quote("SIGNUP_DATE") }}

      from source
  )
  select * from renamed
    