{{
    config(
        materialized = 'incremental',
        incremental_strategy = 'merge',
        unique_key=['listing_id'],
        incremental_predicates=
            ["DBT_INTERNAL_DEST.review_date>= DATEADD(day, -7, CURRENT_DATE)"]
            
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

{% if is_incremental() %}
  AND review_date > (select max(review_date) from {{ this }})
{% endif %}
