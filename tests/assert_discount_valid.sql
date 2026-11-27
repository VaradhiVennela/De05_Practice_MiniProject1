SELECT *
FROM {{ ref('stg_order_items') }}
WHERE discount < 0
   OR discount > (quantity * unit_price)