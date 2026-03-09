select
    r.return_date,
    r.product_key,
    r.territory_key,
    r.return_quantity,
    p.product_name,
    p.subcategory_name,
    p.category_name,
    t.region,
    t.country
from {{ ref('stg_aw_returns') }} r
left join {{ ref('dim_product') }}   p on r.product_key   = p.product_key
left join {{ ref('dim_territory') }} t on r.territory_key = t.territory_key
