WITH src_runways AS (
    SELECT * FROM {{ ref('src_runways') }}
)

SELECT
    runway_id,
    airport_ident,
    runway_length_ft,
    runway_width_ft,
    NVL(NULLIF(runway_surface, ''), '__UNKNOWN__') AS runway_surface,
    runway_lighted,
    runway_closed
FROM src_runways
WHERE 
    (runway_length_ft IS NOT NULL AND runway_length_ft >= 0)
    OR (runway_width_ft IS NOT NULL AND runway_width_ft >= 0)