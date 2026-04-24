with raw_movies as(
    select * from movielens.raw.raw_movies
)
SELECT
movieId as movie_id,
title,
genres
from raw_movies