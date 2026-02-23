{{ config(materialized='incremental', unique_key='listing_id') }}

SELECT
    LISTING_ID, 
    HOST_ID, 
    PROPERTY_TYPE, 
    ROOM_TYPE, 
    CITY, 
    COUNTRY, 
    ACCOMMODATES, 
    BEDROOMS, 
    BATHROOMS, 
    PRICE_PER_NIGHT, 
    {{ tag('price per night') }} as PRICE_PER_NIGHT_TAG,
    created_at
    FROM 
        {{ ref('bronze_listings') }}
