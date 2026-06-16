{{ config(materialized='incremental') }}

SELECT *
FROM {{ source('staging', 'bookings') }}

{% if is_incremental() %}
WHERE CREATED_AT > (
    SELECT COALESCE(
        MAX(CREATED_AT),
        '1990-01-01'
    )
    FROM {{ this }}
)
{% endif %}





--Traditional way to achieve incremeantal lod using vaiable

--{% set incremental_flag = 1 %}
--{% set incremental_col = 'CREATED_AT' %}

/*{% if incremental_flag == 1 %}
WHERE {{ incremental_col }} > (SELECT COALESCE(MAX({{ incremental_col }}), '1990-01-01')FROM {{ this }}
)
{% endif %}*/