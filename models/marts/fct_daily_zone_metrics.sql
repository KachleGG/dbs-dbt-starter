{{ config(
    materialized='table',
    engine='MergeTree()',
    order_by='(datum_jizdy, pickup_location_id)'
) }}

WITH source_data AS (
    SELECT * FROM {{ ref('stg_nyc_yellow_taxi') }} j
    LEFT JOIN {{ ref('dim_zones') }} z ON j.pickup_location_id = z.location_id
    GROUP BY j.datum_jizdy, j.pickup_location_id, z.borough, z.zone_name
)

-- LEFT JOIN možná až po CTE, najít na internetu

SELECT 
count() AS celkem_jizd,
round(sum(j.celkem_usd), 2) AS celkove_trzby_usd,
round(avg(j.vzdalenost_mil), 2) AS prumerna_vzdalenost_mil,
round(avg(j.dysko_usd), 2) AS prumerne_dysko_usd
 FROM source_data