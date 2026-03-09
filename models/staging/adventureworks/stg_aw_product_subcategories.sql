select
    productsubcategorykey   as product_subcategory_key,
    subcategoryname         as subcategory_name,
    productcategorykey      as product_category_key
from {{ ref('aw_product_subcategories') }}
