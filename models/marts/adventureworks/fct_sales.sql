select
    {{ dbt_utils.generate_surrogate_key(['s.order_number', 's.order_line_item']) }}     as order_item_key,
    s.order_number,
    s.order_line_item,
    s.order_date,
    s.stock_date,
    s.product_key,
    s.customer_key,
    s.territory_key,
    s.order_quantity,
    s.source_year,
    p.product_price,
    p.product_cost,
    (s.order_quantity * p.product_price)::decimal(16, 2)                                as revenue,
    (s.order_quantity * p.product_cost)::decimal(16, 2)                                 as cost,
    (s.order_quantity * (p.product_price - p.product_cost))::decimal(16, 2)             as profit,
    p.product_name,
    p.subcategory_name,
    p.category_name,
    c.full_name     as customer_name,
    t.region,
    t.country,
    t.continent
from {{ ref('stg_aw_sales') }} s
left join {{ ref('dim_product') }}   p on s.product_key   = p.product_key
left join {{ ref('dim_customer') }}  c on s.customer_key  = c.customer_key
left join {{ ref('dim_territory') }} t on s.territory_key = t.territory_key
