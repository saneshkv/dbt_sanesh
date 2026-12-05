{{
    config(
        materialized = 'incremental',
        incremental_strategy = 'microbatch',
        event_time='review_date',
        begin='2009-06-20',
        batch_size='year'     
    )
}}

with cte_1 as(
    select 
    *
    from
    {{ref('src_reviews')}}
)


select
*
from
cte_1 where
review_comments is not null


