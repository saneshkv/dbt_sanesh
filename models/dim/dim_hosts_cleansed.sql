with cte_1 as (
select 
* 
from 
{{ref('src_hosts')}}
)

select
{{ dbt_utils.generate_surrogate_key(['HOST_ID']) }} as sk_key,
HOST_ID,
nvl(HOST_NAME,'anonymous') as host_name,
IS_SUPERHOST,
CREATED_AT,
UPDATED_AT
from
cte_1