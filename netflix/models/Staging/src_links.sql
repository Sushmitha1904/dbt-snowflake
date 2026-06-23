with raw_links as (
    select *
    from MOVIES.RAW.raw_links
)
select
    imdbid as imdb_id,
    movieid as movie_id,
    tmdbid as tmdb_id
from raw_links