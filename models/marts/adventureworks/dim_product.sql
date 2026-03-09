select
    p.product_key,
    p.product_sku,
    p.product_name,
    p.model_name,
    p.product_description,
    p.product_color,
    p.product_size,
    p.product_style,
    p.product_cost,
    p.product_price,
    round(p.product_price - p.product_cost, 2)  as product_margin,
    sc.subcategory_name,
    sc.product_subcategory_key,
    c.category_name,
    c.product_category_key
from {{ ref('stg_aw_products') }} p
left join {{ ref('stg_aw_product_subcategories') }} sc
    on p.product_subcategory_key = sc.product_subcategory_key
left join {{ ref('stg_aw_product_categories') }} c
    on sc.product_category_key = c.product_category_key
