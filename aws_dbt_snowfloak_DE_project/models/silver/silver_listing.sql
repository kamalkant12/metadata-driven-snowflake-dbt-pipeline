{{
  config(
    materialized='incremental',
    unique_key='LISTING_ID'
  )
}}

SELECT
    LISTING_ID,
    HOST_ID,
    {{ trimmer('PROPERTY_TYPE') }} AS PROPERTY_TYPE,
    {{trimmer('ROOM_TYPE')}} AS ROOM_TYPE,
    CITY,
    COUNTRY,
    ACCOMMODATES,
    BEDROOMS,
    BATHROOMS,
    PRICE_PER_NIGHT,
    {{ tag('PRICE_PER_NIGHT') }} AS PRICE_PER_NIGHT_TAG,
    CREATED_AT
FROM {{ ref('bronze_listings') }}