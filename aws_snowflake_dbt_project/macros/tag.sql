{% macro tag(col) %}
{% set int_col = col | int %}
    {% if int_col < 100 %}
        'low'
    {% elif int_col < 200 %}
        'medium' 
    {% else %}
        'high'
    {% endif %}
{% endmacro %}
