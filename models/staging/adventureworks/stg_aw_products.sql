select
    productkey                          as product_key,
    productsubcategorykey               as product_subcategory_key,
    productsku                          as product_sku,
    productname                         as product_name,
    modelname                           as model_name,
    productdescription                  as product_description,
    productcolor                        as product_color,
    productsize                         as product_size,
    productstyle                        as product_style,
    productcost::decimal(16, 2)         as product_cost,
    productprice::decimal(16, 2)        as product_price
from {{ ref('aw_products') }}
