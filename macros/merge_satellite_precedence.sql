{% macro merge_satellite_precedence(low_relation, high_relation, key_columns, shared_columns, high_only_columns=[]) %}

with low as (
    select *
    from {{ ref(low_relation) }}
),
high as (
    select *
    from {{ ref(high_relation) }}
),
merged as (
    select
        {% for col in key_columns %}
        coalesce(high.{{ col }}, low.{{ col }}) as {{ col }},
        {% endfor %}

        {% for col in shared_columns %}
        coalesce(high.{{ col }}, low.{{ col }}) as {{ col }},
        {% endfor %}

        {% for col in high_only_columns %}
        high.{{ col }} as {{ col }},
        {% endfor %}

        case
            when high.{{ key_columns[0] }} is not null then 'v2'
            else 'v1'
        end as sat_version
    from low
    full outer join high
        on {% for col in key_columns %}low.{{ col }} = high.{{ col }}{% if not loop.last %} and {% endif %}{% endfor %}
)

select *
from merged

{% endmacro %}
