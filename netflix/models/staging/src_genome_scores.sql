WITH raw_genome_scores AS(
    select * from MOVIELENS.RAW.raw_genome_scores
)
SELECT
movieid,
tagid as tag_ID,
relevance
FROM raw_genome_scores
