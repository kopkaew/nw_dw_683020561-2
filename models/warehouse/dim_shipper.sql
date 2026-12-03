select
    row_number() over (order by shipper_id) as shipper_key,
    shipper_id,
    shipper_company,
    -- address ... country_region
    current_timestamp as insertion_timestamp
from {{ ref('stg_shippers') }}

union all

select
    0 as shipper_key,
    cast(null as integer) as shipper_id,
    'Unknown' as shipper_company,
    current_timestamp as insertion_timestamp