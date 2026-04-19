with source as (
        select * from {{ source('dbt_dev_schema', 'dim_store') }}
  ),
  renamed as (
      select
          {{ adapter.quote("STORE_SK") }},
        {{ adapter.quote("STORE_CODE") }},
        {{ adapter.quote("STORE_NAME") }},
        {{ adapter.quote("CITY") }},
        {{ adapter.quote("STATE_PROVINCE") }},
        {{ adapter.quote("REGION") }},
        {{ adapter.quote("COUNTRY") }},
        {{ adapter.quote("OPEN_DATE") }},
        {{ adapter.quote("SQ_FT") }}

      from source
  )
  select * from renamed
    