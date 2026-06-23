with raw_genome_tags as (
    select *
    from MOVIES.RAW.genome_tags
)
select
    tag,
    tagid as tag_id
from raw_genome_tags