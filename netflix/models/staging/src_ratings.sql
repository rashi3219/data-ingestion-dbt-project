{{ config(materialized='table') }}

WITH raw_ratings AS(
    select * from MOVIELENS.RAW.raw_ratings
)
SELECT
USERID,
MOVIEID,
RATING,
TO_TIMESTAMP_LTZ(TIMESTAMP) AS TIMESTAMP
FROM raw_ratings
