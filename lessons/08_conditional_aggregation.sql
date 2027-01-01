-- Lesson 08 | Conditional aggregation
-- ShopMart | PostgreSQL | January 2025
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.
-- Run each statement separately to inspect its result.

-- 1. Intentional mistake. Filtering the entire input to completed orders gives
-- 11 for both counts and hides six other orders.
SELECT
    COUNT(*) AS total_orders,
    COUNT(*) AS completed_orders
FROM
    orders
WHERE
    order_at >= '2025-01-01'
    AND order_at < '2025-02-01'
    AND status = 'completed';

-- 2. Keep all 17 orders. Expect 11 completed, 3 cancelled and 3 pending.
SELECT
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE status = 'completed'
    ) AS completed_orders,
    COUNT(*) FILTER (
        WHERE status = 'cancelled'
    ) AS cancelled_orders,
    COUNT(*) FILTER (
        WHERE status = 'pending'
    ) AS pending_orders
FROM
    orders
WHERE
    order_at >= '2025-01-01'
    AND order_at < '2025-02-01';

-- 3. FILTER and CASE both count 11 completed orders. COUNT ignores the NULL
-- produced when the CASE condition fails.
SELECT
    COUNT(*) FILTER (
        WHERE status = 'completed'
    ) AS completed_orders,
    COUNT(
        CASE
            WHEN status = 'completed' THEN 1
        END
    ) AS completed_orders_case
FROM
    orders
WHERE
    order_at >= '2025-01-01'
    AND order_at < '2025-02-01';

-- 4. Five distinct customers completed at least one purchase.
SELECT
    COUNT(DISTINCT customer_id) FILTER (
        WHERE status = 'completed'
    ) AS unique_purchasing_customers
FROM
    orders
WHERE
    order_at >= '2025-01-01'
    AND order_at < '2025-02-01';

-- 5. Two completed orders have unknown discounts.
SELECT
    COUNT(*) FILTER (
        WHERE status = 'completed'
        AND discount_amount IS NULL
    ) AS unknown_revenue_orders
FROM
    orders
WHERE
    order_at >= '2025-01-01'
    AND order_at < '2025-02-01';

-- 6. The nine remaining completed orders contribute $1,350. SUM ignores NULL
-- amounts.
SELECT
    SUM(gross_value - discount_amount) FILTER (
        WHERE status = 'completed'
    ) AS total_known_net_revenue
FROM
    orders
WHERE
    order_at >= '2025-01-01'
    AND order_at < '2025-02-01';
