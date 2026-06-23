{{config(materialized='table') }}

with fact_ratings as (
    select * from {{ ref('fct_ratings') }}
),
seeds_dates as (
    select *
    from {{ ref('seed_movie_release_dates') }}
)
select
    f.*,
    case
        when s.release_date is null then 'Unknown'
        else 'Known'
    END AS release_info
from fact_ratings f
left join seeds_dates s
    on f.movie_id = s.movie_id