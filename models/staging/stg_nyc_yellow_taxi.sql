{{ config(materialized='view') }}

-- ==============================================================================
-- STAGING MODEL: stg_yellow_taxi
-- Vrstva: Staging
-- ==============================================================================

WITH source_data AS (
    SELECT * FROM {{ source('raw', 'nyc_yellow_taxi') }}
)

SELECT
    VendorID as vendor_id,
    toDate(tpep_pickup_datetime) as datum_jizdy,
    toDateTime(tpep_pickup_datetime) as pickup_cas,
    toDateTime(tpep_dropoff_datetime) as dropoff_cas,
    DateDiff('minute',
              toDateTime(tpep_pickup_datetime),
              toDateTime(tpep_dropoff_datetime) ) as doba_jizdy_min,
    PULocationID as pu_location_id,
    DOLocationID as do_location_id,
    CASE payment_type
        WHEN 1 THEN 'Karta'
        WHEN 2 THEN 'Hotovost'
        WHEN 3 THEN 'Bez poplatku'
        WHEN 4 THEN 'spor'
        Else 'Jiné' as platebni_metoda_nazev,
    passenger_count as passenger_count,
    trip_distance as trip_distance,
    fare_amount as fare_amount,
    tip_amount as tip_amount,
    total_amount as total_amount
FROM source_data
