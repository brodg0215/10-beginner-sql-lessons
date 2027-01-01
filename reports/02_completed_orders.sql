-- Report 02 | Completed orders
-- ShopMart | PostgreSQL | January 2025
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.

-- Expect 11 orders, 29 units and $1,645 in gross revenue. Customer totals
-- repeat across rows. Sum only order-level values. A missing discount leaves
-- net revenue unknown.
WITH order_quantities AS (
    SELECT
        order_id,
        SUM(quantity) AS items_in_order
    FROM
        order_items
    GROUP BY
        order_id
),
completed_orders AS (
    SELECT
        o.customer_id,
        o.order_id,
        o.order_at,
        o.gross_value,
        o.discount_amount,
        (o.gross_value - o.discount_amount) AS net_revenue,
        oq.items_in_order
    FROM
        orders o
    LEFT JOIN
        order_quantities oq
    ON
        o.order_id = oq.order_id
    WHERE
        o.status = 'completed'
        AND o.order_at >= '2025-01-01'
        AND o.order_at < '2025-02-01'
)
SELECT
    customer_id,
    order_id,
    order_at,
    gross_value,
    discount_amount,
    net_revenue,
    items_in_order,
    COUNT(*) OVER (
        PARTITION BY customer_id
    ) AS completed_orders,
    SUM(items_in_order) OVER (
        PARTITION BY customer_id
    ) AS total_item_quantity,
    SUM(net_revenue) OVER (
        PARTITION BY customer_id
    ) AS total_known_net_revenue,
    COUNT(net_revenue) OVER (
        PARTITION BY customer_id
    ) AS known_revenue_orders,
    COUNT(*) FILTER (
        WHERE net_revenue IS NULL
    ) OVER (
        PARTITION BY customer_id
    ) AS unknown_revenue_orders
FROM
    completed_orders
ORDER BY
    customer_id,
    order_at,
    order_id;
