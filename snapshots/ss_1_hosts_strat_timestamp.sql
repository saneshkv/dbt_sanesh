{% snapshot ss_hosts %}
{{
    config(
        unique_key='HOST_ID',
        strategy= 'timestamp',
        updated_at='CREATED_AT',
        enabled=false
               
    )
}}



select 
*
from 
{{ref('dim_hosts_cleansed')}}

{% endsnapshot %}