{% macro create_snowpipe(pipe_name, target_table, stage_name, file_format, notification_integration) %}
  {% set sql %}
    CREATE OR REPLACE PIPE {{ pipe_name }}
    AUTO_INGEST = TRUE
    INTEGRATION = '{{ notification_integration }}'
    AS
    COPY INTO {{ target_table }}
    FROM @{{ stage_name }}
    FILE_FORMAT = (FORMAT_NAME = '{{ file_format }}');
  {% endset %}

  {{ log("Creating Snowpipe: " ~ pipe_name, info=True) }}
  {% do run_query(sql) %}
  {{ log("Snowpipe created successfully.", info=True) }}
{% endmacro %}