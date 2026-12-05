{% snapshot ss_hosts_3 %}
{{
    config(
        unique_key= 'HOST_ID',
        strategy= 'timestamp',
        updated_at= 'CREATED_AT',
        hard_deletes= 'new_record',
        enabled=false
               
    )
}}



select 
*
from 
{{ref('dim_hosts_cleansed')}}

{% endsnapshot %}