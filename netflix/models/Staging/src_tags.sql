with raw_tags as (
    select *
    from MOVIES.RAW.raw_tags
)
select
    movieid as movie_id,
    tag,
    to_timestamp_ltz(timestamp_c) as tag_timestamp,
    userid as user_id
from raw_tags