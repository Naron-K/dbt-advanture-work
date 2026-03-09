select
    returndate      as return_date,
    territorykey    as territory_key,
    productkey      as product_key,
    returnquantity  as return_quantity
from {{ ref('aw_returns') }}
