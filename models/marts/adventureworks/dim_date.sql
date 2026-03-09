select
    date_day,
    year(date_day)                                                          as year,
    month(date_day)                                                         as month_number,
    monthname(date_day)                                                     as month_name,
    day(date_day)                                                           as day_of_month,
    quarter(date_day)                                                       as quarter,
    dayname(date_day)                                                       as day_name,
    case when dayofweek(date_day) in (0, 6) then true else false end        as is_weekend
from {{ ref('stg_aw_calendar') }}
