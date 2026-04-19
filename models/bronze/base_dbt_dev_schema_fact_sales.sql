with source as (
        select * from {{ source('dbt_dev_schema', 'fact_sales') }}
  ),
  renamed as (
      select
          {{ adapter.quote("SALES_ID") }},
        {{ adapter.quote("DATE_SK") }},
        {{ adapter.quote("STORE_SK") }},
        {{ adapter.quote("PRODUCT_SK") }},
        {{ adapter.quote("CUSTOMER_SK") }},
        {{ adapter.quote("PROMOTION_SK") }},
        {{ adapter.quote("QUANTITY") }},
        {{ adapter.quote("UNIT_PRICE") }},
        {{ adapter.quote("GROSS_AMOUNT") }},
        {{ adapter.quote("DISCOUNT_AMOUNT") }},
        {{ adapter.quote("NET_AMOUNT") }},
        {{ adapter.quote("PAYMENT_METHOD") }}

      from source
  )
  select * from renamed
    