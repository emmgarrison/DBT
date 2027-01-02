
{{
    config
    (
        materialized = 'table'
    )
}}

with CTE as
(
    select
    SESSION_ID,
    USER_ID,
    BROWSER,
    DEVICE_TYPE,
    b.country_name as country_name,
    b.continent as continent,
    b.currency as currency,
    START_TIME,
    END_TIME,
    PAGES_VISITED,
    CURRENT_TIMESTAMP as INSERT_DTS
    from {{source('session','SESSION_SRC')}} a
    left join DBT_DB.PUBLIC.COUNTRY_CODE b
    -- left join {{ref('country_code')}} b
    on a.COUNTRY_CODE = b.COUNTRY_CODE
)
select * from CTE