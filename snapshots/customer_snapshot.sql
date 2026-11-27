{% snapshot customer_snapshot %}

{{
    config(
        target_schema='snapshots',
        unique_key='customer_id',
        strategy='check',
        check_cols=['customer_name', 'email', 'signup_date']
    )
}}

SELECT
    customer_id,
    customer_name,
    email,
    signup_date
FROM {{ ref('stg_customers') }}

{% endsnapshot %}