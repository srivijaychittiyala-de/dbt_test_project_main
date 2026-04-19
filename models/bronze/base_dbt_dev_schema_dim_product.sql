with source as (
        select * from {{ source('dbt_dev_schema', 'dim_product') }}
  ),
  renamed as (
      select
          {{ adapter.quote("PRODUCT_SK") }},
        {{ adapter.quote("PRODUCT_CODE") }},
        {{ adapter.quote("PRODUCT_NAME") }},
        {{ adapter.quote("DEPARTMENT") }},
        {{ adapter.quote("CATEGORY") }},
        {{ adapter.quote("SUPPLIER_SK") }},
        {{ adapter.quote("LIST_PRICE") }},
        {{ adapter.quote("UOM") }}

      from source
  )
  select * from renamed
    