{{ config(
    materialized='table',
    engine='MergeTree()',
    order_by='(location_id)'
) }}


WITH source_data AS (
    SELECT * FROM {{ ref("yt", "stg_taxi_zones") }}
)

SELECT
    location_id,
    borough,
    zone_name,
    service_zone
FROM source_data