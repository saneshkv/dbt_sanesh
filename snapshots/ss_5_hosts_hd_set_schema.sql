{% snapshot ss_hosts_5 %}
{{
    config(
        unique_key= 'HOST_ID',
        strategy= 'timestamp',
        updated_at= 'CREATED_AT',
        hard_deletes= 'invalidate',
        dbt_valid_to_current= "to_date('9999-12-31')",
        schema = 'sanesh',
        enabled=false
               
    )
}}



select 
*
from 
{{ref('dim_hosts_cleansed')}}

{% endsnapshot %}