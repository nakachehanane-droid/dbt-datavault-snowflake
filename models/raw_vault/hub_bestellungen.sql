{{config(materialized='incremental')}}
with quelle as (
    select 
    hk_bestellungen,
    bestell_id,
    load_date,
    record_source
    from 
    {{ref('stg_tpch_orders')}} 
qualify row_number() over (partition by hk_bestellungen order by load_date) = 1
)
select * 
from quelle
{% if is_incremental() %} 
    where hk_bestellungen not in (select hk_bestellungen from {{ this }})     
{% endif %}