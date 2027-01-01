-- Report 01 | Customer activity
-- ShopMart | PostgreSQL | January 2025
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.

-- Expect 8 customers, 17 orders, 11 completed orders and 7 orders with positive
-- discounts across all statuses. Customer 105 has zero orders.
SELECT
    c.customer_id,
    c.channel,
    COUNT(o.order_id) AS total_orders,
    COUNT(o.order_id) FILTER (
        WHERE o.status = 'completed'
    ) AS completed_orders,
    COUNT(o.order_id) FILTER (
        WHERE o.discount_amount > 0
    ) AS discounted_orders
FROM
    customers c
LEFT JOIN
    orders o
ON
    c.customer_id = o.customer_id
    AND o.order_at >= '2025-01-01'
    AND o.order_at < '2025-02-01'
GROUP BY
    c.customer_id,
    c.channel
ORDER BY
    completed_orders DESC,
    c.customer_id;
