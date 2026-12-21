{{config(materialized='incremental')}}
with quelle as(select 
      hk_kunde,
      kunde_id,
      load_date,
      record_source
from 
    {{ref('stg_tpch_customer')}} 
qualify row_number() over (partition by hk_kunde order by load_date) = 1
)
select * 
from quelle
{% if is_incremental() %} 
    where hk_kunde not in (select hk_kunde from {{ this }})     
{% endif %}