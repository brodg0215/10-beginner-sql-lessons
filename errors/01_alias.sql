-- Error example 01 | Lesson 01 | Alias scope
-- ShopMart | PostgreSQL
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.

-- Intentional error. Run separately outside a transaction. Expect SQLSTATE
-- 42703 because WHERE cannot reference the SELECT alias total_orders. See
-- lessons/01_alias_scope.sql for the correction.
SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM
    orders
WHERE
    total_orders > 1
GROUP BY
    customer_id
ORDER BY
    total_orders DESC,
    customer_id;
