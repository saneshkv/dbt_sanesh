{% snapshot ss_hosts_8 %}
{{
    config(
        unique_key= ['HOST_ID','HOST_NAME'],
        strategy= 'timestamp',
        updated_at= 'CREATED_AT',
        hard_deletes= 'invalidate',
        dbt_valid_to_current= "to_date('9999-12-31')",
        database='db_sanesh',
        schema = 'sanesh',
        snapshot_meta_column_names=  {
                                    'dbt_scd_id':'hash_id',
                                    'dbt_updated_at':'updated_ts',
                                    'dbt_valid_from':'validity_start',
                                    'dbt_valid_to':'validity_end'
                                    },
        enabled=false
               
    )
}}



select 
*
from 
{{ref('dim_hosts_cleansed')}}

{% endsnapshot %}