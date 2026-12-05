{{
    config(
        materialized = 'incremental',
        incremental_strategy = 'merge',
        unique_key=['listing_id'],
        on_schema_change='sync_all_columns' 
            
    )
}}

with cte_1 as(
    select 
    *
    from
    {{ref('src_reviews')}}
)


select
*,null as new_id
from
cte_1 where
review_comments is not null

{% if is_incremental() %}
  AND review_date > (select max(review_date) from {{ this }})
{% endif %}
