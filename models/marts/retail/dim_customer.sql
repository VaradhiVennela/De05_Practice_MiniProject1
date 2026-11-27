SELECT
    customer_id,
    customer_name,
    email,
    signup_date,
    dbt_valid_from,
    dbt_valid_to,
    dbt_scd_id
FROM {{ ref('customer_snapshot') }}