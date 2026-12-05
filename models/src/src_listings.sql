{{
    config(
        materialized = 'table',
        transient = false,
        cluster_by = ['listing_id' ,'host_id'],
        copy_grants = true,
        enabled=true

    )
}}


with cte_1 as (
select 
* 
from 
{{source('airbnb','listings')}}
)

select
id as listing_id,
listing_url,
name as listing_name,
room_type,
minimum_nights,
host_id,
price as price_str,
created_at,
updated_at 
from
cte_1

