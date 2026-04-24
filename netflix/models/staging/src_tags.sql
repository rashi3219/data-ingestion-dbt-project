{{ config(materialized='table') }}
WITH raw_tags AS(
    select * from MOVIELENS.RAW.raw_tags
)
SELECT
USERID,
MOVIEID,
TAG,
TO_TIMESTAMP_LTZ(TIMESTAMP) AS TAG_TIMESTAMP
FROM raw_tags
