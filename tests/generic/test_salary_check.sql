{% test salary_check(model,column_name) %}
select * from
{{ model }}
where {{ column_name }} < 10000
{% endtest %}
--any value in that column less than 10000 fails