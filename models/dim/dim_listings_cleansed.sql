with cte1 as(
    select
    *
    from
    {{ref('src_listings')}}
)

select
LISTING_ID,
LISTING_URL,
LISTING_NAME,
ROOM_TYPE,
case when MINIMUM_NIGHTS=0 then 1 else minimum_nights end as MINIMUM_NIGHTS,
HOST_ID,
replace(PRICE_STR,'$','') as PRICE_STR,
CREATED_AT,
UPDATED_AT
from
cte1