{%macro hash_key(spalten)%}
md5(upper(
{%for s in spalten%}coalesce(trim(cast({{s}} as varchar)),'^^')
 {% if not loop.last %}|| '||' ||{% endif %}{% endfor %})){% endmacro %}