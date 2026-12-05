{% snapshot ss_9_hosts_strat_check_cj %}
{{
    config(
        unique_key='HOST_ID',
        strategy= 'check',
        check_cols= 'all',
        enabled=true
               
    )
}}



select 
l.*
from 
{{ref('dim_hosts_cleansed')}} l
cross join 
(select column1 from values(1),(2),(3),(4),(5),(6),(11),(12),(13),(14),(15),(16),(21),(22),(23),(24),(25),(26)) b



{% endsnapshot %}