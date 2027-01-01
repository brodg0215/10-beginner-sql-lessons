-- Lesson 07 | Window functions
-- ShopMart | PostgreSQL | January 2025
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.
-- Run each statement separately to inspect its result.

-- 1. Grouping returns one row for each of five purchasing customers.
SELECT
    customer_id,
    COUNT(*) AS completed_orders
FROM
    orders
WHERE
    status = 'completed'
    AND order_at >= '2025-01-01'
    AND order_at < '2025-02-01'
GROUP BY
    customer_id
ORDER BY
    customer_id;

-- 2. A window count preserves all 11 orders. Customer 101 has three rows, each
-- showing a count of 3.
SELECT
    customer_id,
    order_id,
    gross_value,
    discount_amount,
    COUNT(*) OVER (
        PARTITION BY customer_id
    ) AS completed_orders
FROM
    orders
WHERE
    status = 'completed'
    AND order_at >= '2025-01-01'
    AND order_at < '2025-02-01'
ORDER BY
    customer_id,
    order_id;

-- 3. Number orders within each customer. The order ID breaks timestamp ties.
-- Customer 101 receives sequence numbers 1, 2 and 3.
SELECT
    customer_id,
    order_at,
    order_id,
    gross_value,
    discount_amount,
    ROW_NUMBER() OVER (
        PARTITION BY customer_id
        ORDER BY order_at, order_id
    ) AS order_num
FROM
    orders
WHERE
    status = 'completed'
    AND order_at >= '2025-01-01'
    AND order_at < '2025-02-01'
ORDER BY
    customer_id,
    order_at,
    order_id;
