{{ log("its sunday today", info=True) }}
{{ log("its 18th today") }}

{% set val= 'sanesh' %}
{{ log("my name is " ~ val , info=True) }}

select 
{{10+2}} as result,
'{{"airbnb" | upper}}' as project_name

{% set color='orange' %}
{% if color=='red' %}
    {{log("stop",info=True)}}
{% elif color=='orange' %}
    {{log("wait",info=True)}}
{% elif color=='green' %}
    {{log("go",info=True)}}
{% else %}
    {{log('invalid value',info=True)}}
{% endif %}


{% set columns = ['HOST_ID','listing_id','is_superhost'] %}
{% for column in columns %}
    {{ log(column, info=True )}}
{% endfor %}

{% set columns = ['HOST_ID','listing_id','is_superhost'] %}
{% for column in columns %}
    select '{{column}}' as column_name
    {% if not loop.last %}
        union all
    {% endif %}
{% endfor %}

{% set columns = ['a','b','c'] %}
{% for column in columns %}
    select '{{column}}' as column_name
        union all
{% endfor %}




{% set columns = ['HOST_ID','listing_id','is_superhost'] %}
{% set tables = ['table_1','table_2','table_3'] %}

{% for table in tables %}
    {% for column in columns %}
        select '{{column}}' as column_name from '{{table}}'
        {% if not loop.last and loop.parent is defined %}
            union all
        {% endif %}

    {% endfor %}
{% endfor %}




{% set columns = ['HOST_ID','listing_id','is_superhost'] %}
{% set tables = ['table_1','table_2','table_3'] %}

{% for table in tables %}
        select '{{columns[loop.index0]}}' as column_name from '{{table}}'
        {% if not loop.last %}
            union all
        {% endif %}

{% endfor %}
