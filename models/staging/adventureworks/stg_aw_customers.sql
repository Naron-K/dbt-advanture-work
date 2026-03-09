select
    customerkey                                                         as customer_key,
    prefix,
    firstname                                                           as first_name,
    lastname                                                            as last_name,
    firstname || ' ' || lastname                                        as full_name,
    birthdate                                                           as birth_date,
    case maritalstatus
        when 'M' then 'Married'
        when 'S' then 'Single'
    end                                                                 as marital_status,
    case gender
        when 'M' then 'Male'
        when 'F' then 'Female'
    end                                                                 as gender,
    emailaddress                                                        as email_address,
    annualincome                                                        as annual_income,
    totalchildren                                                       as total_children,
    educationlevel                                                      as education_level,
    occupation,
    case homeowner
        when 'Y' then true
        when 'N' then false
    end                                                                 as is_homeowner
from {{ ref('aw_customers') }}
