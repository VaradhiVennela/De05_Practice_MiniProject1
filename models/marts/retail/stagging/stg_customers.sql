SELECT
    CAST(customer_id AS INTEGER) AS customer_id,
    TRIM(customer_name) AS customer_name,
    LOWER(TRIM(email)) AS email,
    CAST(signup_date AS DATE) AS signup_date

FROM {{ ref('customers') }}