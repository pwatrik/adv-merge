{% macro duckdb__get_escape_characters() %}
    {# automate_dv 0.11.5 has no duckdb/default implementation for this dispatch target #}
    {% do return(('"', '"')) %}
{% endmacro %}

{% macro default__get_escape_characters() %}
    {% do return(('"', '"')) %}
{% endmacro %}

{% macro duckdb__cast_date(column_str, as_string=false, alias=none) %}
    {% if not as_string %}
        CAST({{ column_str }} AS DATE)
    {% else %}
        CAST('{{ column_str }}' AS DATE)
    {% endif %}
    {% if alias %} AS {{ alias }} {% endif %}
{% endmacro %}

{% macro default__cast_date(column_str, as_string=false, alias=none) %}
    {{ duckdb__cast_date(column_str=column_str, as_string=as_string, alias=alias) }}
{% endmacro %}

{% macro duckdb__cast_datetime(column_str, as_string=false, alias=none, date_type=none) %}
    CAST({{ column_str }} AS TIMESTAMP)
    {% if alias %} AS {{ alias }} {% endif %}
{% endmacro %}

{% macro default__cast_datetime(column_str, as_string=false, alias=none, date_type=none) %}
    {{ duckdb__cast_datetime(column_str=column_str, as_string=as_string, alias=alias, date_type=date_type) }}
{% endmacro %}

{% macro duckdb__type_binary(for_dbt_compare=false) %}
    VARCHAR
{% endmacro %}

{% macro duckdb__hash_alg_md5() %}
    {% do return("UPPER(MD5([HASH_STRING_PLACEHOLDER]))") %}
{% endmacro %}

{% macro duckdb__hash_alg_sha256() %}
    {% do return("UPPER(SHA256([HASH_STRING_PLACEHOLDER]))") %}
{% endmacro %}

{% macro duckdb__hash_alg_sha1() %}
    {% do return("UPPER(SHA1([HASH_STRING_PLACEHOLDER]))") %}
{% endmacro %}
