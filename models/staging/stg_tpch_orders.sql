with quelle as(
    select 
    o_orderkey as bestell_id,
    o_custkey as kunde_id,
    o_orderstatus as status,
    o_totalprice as gesamtpreis,
    o_orderdate as bestelldatum,
    o_orderpriority as prioritaet

    from 
      {{source('tpch','orders')}}
)

select 
     {{hash_key(['bestell_id'])}} as hk_bestellungen,
     {{hash_key(['kunde_id'])}} as hk_kunde,
     {{hash_key(['kunde_id','bestell_id'])}} as hk_kunde_bestellung	,
     {{hash_key(['status','gesamtpreis',' bestelldatum','prioritaet'])}} as hashdiff,
      *,
    cast(current_timestamp() as timestamp_ntz) as load_date,
    'TPCH.ORDERS' as record_source
from 
   quelle