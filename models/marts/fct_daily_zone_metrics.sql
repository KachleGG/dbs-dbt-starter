{{ config(
    materialized='table',
    engine='MergeTree()',
    order_by='(datum_jizdy, pickup_location_id)'
) }}

WITH source_data AS (
    SELECT
        j.datum_jizdy,
        j.pickup_location_id,
        z.borough,
        z.zone_name,
        j.celkem_usd,
        j.vzdalenost_mil,
        j.dysko_usd
    FROM {{ ref('stg_nyc_yellow_taxi') }} j
    LEFT JOIN {{ ref('dim_zones') }} z ON j.pickup_location_id = z.location_id
)

SELECT 
    datum_jizdy,
    pickup_location_id,
    borough,
    zone_name,
    count() AS celkem_jizd,
    round(sum(celkem_usd), 2) AS celkove_trzby_usd,
    round(avg(vzdalenost_mil), 2) AS prumerna_vzdalenost_mil,
    round(avg(dysko_usd), 2) AS prumerne_dysko_usd
FROM source_data
GROUP BY datum_jizdy, pickup_location_id, borough, zone_name