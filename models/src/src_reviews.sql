{{
    config(
        materialized = 'table'

        
    )
}}


with cte_1 as (
select
*
from
{{source('airbnb','reviews')}}
)

select 
listing_id,
date as review_date,
reviewer_name,
comments as review_comments,
sentiment as review_sentiment
from
cte_1