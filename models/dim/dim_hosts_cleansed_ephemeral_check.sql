with cte_1 as (
select 
* 
from 
{{ref('src_hosts_ephemeral')}}
)

select
HOST_ID,
nvl(HOST_NAME,'anonymous') as host_name,
IS_SUPERHOST,
CREATED_AT,
UPDATED_AT
from
cte_1