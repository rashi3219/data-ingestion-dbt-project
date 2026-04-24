{{ 
    config(
    materialized='incremental',
    on_schema_change='fail'
)}}

WITH SRC_RATINGS AS (
    SELECT * FROM {{ ref('src_ratings') }}
)

SELECT 
MOVIEID,
RATING,
TIMESTAMP,
USERID
FROM SRC_RATINGS
WHERE RATING IS NOT NULL

{% if is_incremental() %}
    AND TIMESTAMP > (SELECT MAX(TIMESTAMP) from {{ this }})
{% endif %}