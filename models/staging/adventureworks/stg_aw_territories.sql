select
    salesterritorykey   as territory_key,
    region,
    country,
    continent
from {{ ref('aw_territories') }}
