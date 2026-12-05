{% snapshot ss_hosts_2 %}
{{
    config(
        unique_key= 'HOST_ID',
        strategy= 'timestamp',
        updated_at= 'CREATED_AT',
        hard_deletes= 'invalidate',
        enabled=false
               
    )
}}



select 
*
from 
{{ref('dim_hosts_cleansed')}}

{% endsnapshot %}