with genome_tags AS(
    SELECT * FROM {{ ref('src_genome_tags') }}
)
SELECT
INITCAP(TRIM(TAG)) AS TAGS,
TAG_ID
FROM genome_tags