{{
    config(
        materialized = 'table',
        pre_hook = ["INSERT INTO {{ target.schema }}.audit_log VALUES ('pre_hook','{{ this }}', CURRENT_TIMESTAMP)"],
        post_hook =["INSERT INTO {{ target.schema }}.audit_log VALUES ('post_hook','{{ this }}', CURRENT_TIMESTAMP)"]              
    )
}}

with cte_1 as
(
select
*
from
{{ref('dim_listings_cleansed_v2')}}
)
,
cte_2 as
(
    select
    *
    from 
{{ref('dim_hosts_cleansed')}}
)


select
a.LISTING_ID,
a.LISTING_NAME,
a.ROOM_TYPE,
a.MINIMUM_NIGHTS,
a.HOST_ID,
a.PRICE,
b.HOST_NAME,
b.IS_SUPERHOST AS HOST_IS_SUPERHOST,
a.CREATED_AT,
greatest(a.UPDATED_AT,b.UPDATED_AT) as updated_at
from 
cte_1 a
left join
cte_2 b
on a.listing_id=b.host_id
where
a.MINIMUM_NIGHTS='{{var('min_nights')}}'
