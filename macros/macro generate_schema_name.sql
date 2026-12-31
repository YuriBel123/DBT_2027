{% macro generate_schema_name(custom_schema_name, node) -%}
    {%- set env_schema = env_var('DBT_SCHEMA', target.schema) -%}

    {%- if custom_schema_name is none -%}
        {{ env_schema }}
    {%- else -%}
        {{ env_schema }}_{{ custom_schema_name | trim }}
    {%- endif -%}
{%- endmacro %}
