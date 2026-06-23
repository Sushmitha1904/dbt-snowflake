{{config(
    materialized='table')
}}

with raw_ratings as (
    select *
    from MOVIES.RAW.ratings
)
select
    movieid as movie_id,
    rating,
    to_timestamp_ltz(timestamp_c) as rating_timestamp,
    userid as user_id
from raw_ratings