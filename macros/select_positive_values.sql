{% macro select_positive_values(model, column_name) %}
  {% set query %}
    SELECT * FROM {{ model }} WHERE {{ column_name }} > 0
  {% endset %}

  {{ log("Executing query: " ~ query, info=True) }}
  {% set results = run_query(query) %}

  {% if execute %}
    {{ log("Row count: " ~ results | length, info=True) }}
  {% endif %}
{% endmacro %}

