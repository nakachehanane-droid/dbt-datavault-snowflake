{{ config(materialized='incremental')}}

with quelle as (
    select
        hk_bestellungen,
        hashdiff,
        status,
        gesamtpreis,
        bestelldatum,
        prioritaet,
        load_date,
        record_source
    from {{ ref('stg_tpch_orders') }}
)
{% if is_incremental() %}
, letzte_version as (
    select hk_bestellungen, hashdiff
    from {{ this }}
    qualify row_number() over (partition by hk_bestellungen order by load_date desc) = 1
)
{% endif %}

select q.*
from quelle q
{% if is_incremental() %}
left join letzte_version lv
    on q.hk_bestellungen = lv.hk_bestellungen
where lv.hashdiff is null
   or lv.hashdiff <> q.hashdiff
{% endif %}