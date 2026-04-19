with source as (
        select * from {{ source('dbt_dev_schema', 'fact_returns') }}
  ),
  renamed as (
      select
          {{ adapter.quote("SALES_ID") }},
        {{ adapter.quote("DATE_SK") }},
        {{ adapter.quote("STORE_SK") }},
        {{ adapter.quote("PRODUCT_SK") }},
        {{ adapter.quote("RETURNED_QTY") }},
        {{ adapter.quote("RETURN_REASON") }},
        {{ adapter.quote("REFUND_AMOUNT") }}

      from source
  )
  select * from renamed
    