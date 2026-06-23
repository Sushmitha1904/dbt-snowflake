with raw_genome_scores as (
    select *
    from MOVIES.RAW.genome_scores
)
select
    movieid as movie_id,
    relevance,
    tagid as tag_id
from raw_genome_scores