select
    productcategorykey  as product_category_key,
    categoryname        as category_name
from {{ ref('aw_product_categories') }}
