{{ config(materialized='incremental') }}

with quelle as (
    select
        hk_kunde,
        hashdiff,
        kunde_name,
        adresse,
        nation_id,
        telefon,
        kontostand,
        marktsegment,
        load_date,
        record_source
    from {{ ref('stg_tpch_customer') }}
)

{% if is_incremental() %}
, letzte_version as (
    select hk_kunde, hashdiff
    from {{ this }}
    qualify row_number() over (partition by hk_kunde order by load_date desc) = 1
)
{% endif %}

select q.*
from quelle q
{% if is_incremental() %}
left join letzte_version lv
    on q.hk_kunde = lv.hk_kunde
where lv.hashdiff is null
   or lv.hashdiff <> q.hashdiff
{% endif %}