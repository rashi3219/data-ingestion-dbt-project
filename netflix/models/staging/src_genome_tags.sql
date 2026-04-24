WITH raw_genome_tags AS(
    select * from MOVIELENS.RAW.raw_genome_tags
)
SELECT
tag,
tagid as tag_ID
FROM raw_genome_tags
