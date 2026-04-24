{{ config(materialized='table') }}

WITH fct_ratings AS(
    SELECT * FROM {{ ref('fct_ratings') }}
),
seed_dates AS(
    SELECT * FROM {{ ref('seed_movie_release_date') }}
)

SELECT
    f.*,
    CASE WHEN
        d.release_date is NULL THEN 'Unknown'
        ELSE 'Known'
    END AS rating_info
FROM fct_ratings f 
left join seed_dates d 
on f.MOVIEID=d.MOVIE_ID