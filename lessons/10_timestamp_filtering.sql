-- Lesson 10 | Timestamp boundaries
-- ShopMart | PostgreSQL | January 2025
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.
-- Run each statement separately to inspect its result.

-- 1. Intentional undercount. The upper bound misses order 1004, leaving 16
-- orders.
SELECT
    COUNT(*) AS total_orders
FROM
    orders
WHERE
    order_at BETWEEN '2025-01-01' AND '2025-01-31';

-- 2. A date cast to a timestamp starts at midnight on January 31.
SELECT
    '2025-01-31'::TIMESTAMP AS upper_boundary;

-- 3. Inclusive comparisons reproduce the same 16 orders.
SELECT
    COUNT(*) AS total_orders
FROM
    orders
WHERE
    order_at >= '2025-01-01 00:00:00'
    AND order_at <= '2025-01-31 00:00:00';

-- 4. Find the one excluded order, 1004, completed on January 31 at 23:59:30.
SELECT
    order_id,
    order_at,
    status
FROM
    orders
WHERE
    order_at > '2025-01-31'
    AND order_at < '2025-02-01';

-- 5. The last whole second gives 17 here but would miss 23:59:59.001.
SELECT
    COUNT(*) AS total_orders
FROM
    orders
WHERE
    order_at BETWEEN '2025-01-01 00:00:00'
                 AND '2025-01-31 23:59:59';

-- 6. Use a half-open interval. Include all 17 January orders and exclude order
-- 1019 at midnight on February 1.
SELECT
    COUNT(*) AS total_orders
FROM
    orders
WHERE
    order_at >= '2025-01-01'
    AND order_at < '2025-02-01';

-- 7. Casting each timestamp to a date also gives 17. A regular index on
-- order_at may be less useful for this expression.
SELECT
    COUNT(*) AS total_orders
FROM
    orders
WHERE
    order_at::DATE BETWEEN '2025-01-01' AND '2025-01-31';
