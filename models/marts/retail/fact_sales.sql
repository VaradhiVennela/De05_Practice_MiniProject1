WITH order_details AS (
    SELECT
        order_id,
        customer_id,
        order_date,
        status
    FROM {{ ref('stg_orders') }}
    WHERE status IN ('completed', 'shipped')
),

sales_details AS (
    SELECT
        oi.item_id,
        od.order_id,
        od.customer_id,
        od.order_date,
        od.status,
        oi.product_id,
        p.product_name,
        p.category,
        oi.quantity,
        oi.unit_price,
        oi.discount,
        (oi.quantity * oi.unit_price) - oi.discount AS sales_amount
    FROM {{ ref('stg_order_items') }} AS oi
    INNER JOIN order_details AS od
        ON oi.order_id = od.order_id
    INNER JOIN {{ ref('stg_products') }} AS p
        ON oi.product_id = p.product_id
)

SELECT *
FROM sales_details