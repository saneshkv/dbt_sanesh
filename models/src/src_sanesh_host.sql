with cte1 as 
(
select * from {{ref('src_hosts')}},
),
cte2 as(
select * from {{source('dum','host_dummy')}}
)
select 
b.*
from
cte1 a inner join
cte2 b on
a.host_id=b.host_id
