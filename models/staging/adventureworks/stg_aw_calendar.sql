select
    date as date_day
from {{ ref('aw_calendar') }}
