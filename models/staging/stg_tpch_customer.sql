with quelle as(

select 
   c_custkey as kunde_id,
   c_name as	kunde_name,
   c_address as	adresse,
   c_nationkey as	nation_id,
   c_phone as	telefon,
   c_acctbal as	kontostand,
   c_mktsegment  as	marktsegment,
 
   from {{source('tpch','customer')}}
)
select 
   {{ hash_key(['kunde_id']) }} as hk_kunde,
{{ hash_key(['kunde_name', 'adresse', 'nation_id', 'telefon', 'kontostand', 'marktsegment']) }} as hashdiff,
    *,
    cast(current_timestamp() as timestamp_ntz) as load_date,
    'TPCH.CUSTOMER' as record_source
from quelle