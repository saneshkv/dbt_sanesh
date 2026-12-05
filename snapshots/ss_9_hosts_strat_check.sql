{% snapshot ss_9_hosts_strat_check %}
{{
    config(
        unique_key='HOST_ID',
        strategy= 'check',
        check_cols= 'all',
        enabled=true
               
    )
}}



select 
*
from 
{{ref('dim_hosts_cleansed')}}

{% endsnapshot %}