-- Lesson 09 | Integer division
-- ShopMart | PostgreSQL | January 2025
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.
-- Run each statement separately to inspect its result.

-- 1. Intentional mistake. Integer division truncates 11 / 17 to zero before
-- multiplication.
SELECT
    COUNT(*) FILTER (
        WHERE status = 'completed'
    ) / COUNT(*) * 100 AS order_completion_rate_pct
FROM
    orders
WHERE
    order_at >= '2025-01-01'
    AND order_at < '2025-02-01';

-- 2. Both casts give approximately 0.6471 by converting the numerator first.
SELECT
    11::NUMERIC / 17,
    CAST(11 AS NUMERIC) / 17;

-- 3. Casting after division leaves zero. Casting first gives about 64.71
-- percent.
SELECT
    (11 / 17)::NUMERIC * 100 AS incorrect_result,
    11::NUMERIC / 17 * 100 AS correct_result;

-- 4. Round the final percentage to two decimal places. Expect 64.71.
SELECT
    ROUND(
        COUNT(*) FILTER (
            WHERE status = 'completed'
        )::NUMERIC / COUNT(*) * 100,
        2
    ) AS order_completion_rate_pct
FROM
    orders
WHERE
    order_at >= '2025-01-01'
    AND order_at < '2025-02-01';

-- 5. Expect 64.71 again. NULLIF returns a NULL denominator for empty input,
-- avoiding division by zero.
SELECT
    ROUND(
        COUNT(*) FILTER (
            WHERE status = 'completed'
        )::NUMERIC / NULLIF(COUNT(*), 0) * 100,
        2
    ) AS order_completion_rate_pct
FROM
    orders
WHERE
    order_at >= '2025-01-01'
    AND order_at < '2025-02-01';
