WITH raw_links AS(
    select * from MOVIELENS.RAW.raw_links
)
SELECT
movieid,
imdbid,
tmdbid
FROM raw_links
