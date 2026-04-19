with source as (
        select * from {{ source('dbt_dev_schema', 'dim_date') }}
  ),
  renamed as (
      select
          {{ adapter.quote("DATE_SK") }},
        {{ adapter.quote("DATE") }},
        {{ adapter.quote("DAY") }},
        {{ adapter.quote("MONTH") }},
        {{ adapter.quote("MONTH_NAME") }},
        {{ adapter.quote("QUARTER") }},
        {{ adapter.quote("YEAR") }},
        {{ adapter.quote("DAY_OF_WEEK") }},
        {{ adapter.quote("DAY_NAME") }},
        {{ adapter.quote("IS_WEEKEND") }},
        {{ adapter.quote("IS_MONTH_END") }},
        {{ adapter.quote("IS_MONTH_START") }},
        {{ adapter.quote("IS_QUARTER_END") }},
        {{ adapter.quote("IS_QUARTER_START") }}

      from source
  )
  select * from renamed
    