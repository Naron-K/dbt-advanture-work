with sales_2020 as (
    select *, 2020 as source_year from {{ ref('aw_sales_2020') }}
),

sales_2021 as (
    select *, 2021 as source_year from {{ ref('aw_sales_2021') }}
),

sales_2022 as (
    select *, 2022 as source_year from {{ ref('aw_sales_2022') }}
),

unioned as (
    select * from sales_2020
    union all
    select * from sales_2021
    union all
    select * from sales_2022
)

select
    orderdate       as order_date,
    stockdate       as stock_date,
    ordernumber     as order_number,
    productkey      as product_key,
    customerkey     as customer_key,
    territorykey    as territory_key,
    orderlineitem   as order_line_item,
    orderquantity   as order_quantity,
    source_year
from unioned
