{{config(materialized='incremental')}}
with quelle as (
    select 
    hk_kunde_bestellung,
    hk_kunde,
	hk_bestellungen,
    load_date,
    record_source
    from 
    {{ref('stg_tpch_orders')}} 
qualify row_number() over (partition by hk_kunde_bestellung order by load_date) = 1
)
select * 
from quelle
{% if is_incremental() %} 
    where hk_kunde_bestellung not in (select hk_kunde_bestellung from {{ this }})     
{% endif %}