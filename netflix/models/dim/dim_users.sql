WITH ratings AS(
    SELECT DISTINCT USERID FROM {{ ref('src_ratings') }}
),

tags AS(
    SELECT DISTINCT USERID FROM {{ ref('src_tags') }}
)

SELECT DISTINCT USERID FROM(
    SELECT * FROM ratings
    UNION
    SELECT * FROM tags
)