select
    customer_key,
    prefix,
    first_name,
    last_name,
    full_name,
    birth_date,
    marital_status,
    gender,
    email_address,
    annual_income,
    total_children,
    education_level,
    occupation,
    is_homeowner
from {{ ref('stg_aw_customers') }}
