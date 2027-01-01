-- Lesson 03 | Filtering groups with HAVING
-- ShopMart | PostgreSQL | January 2025
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.

-- Require at least one order and compare the total with the completed count.
-- Customers 104 and 108 each completed both orders.
SELECT
    c.customer_id,
    c.channel,
    COUNT(o.order_id) AS total_orders,
    COUNT(o.order_id) FILTER (
        WHERE o.status = 'completed'
    ) AS completed_orders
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
HAVING
    COUNT(o.order_id) > 0
    AND COUNT(o.order_id) = COUNT(o.order_id) FILTER (
        WHERE o.status = 'completed'
    );
