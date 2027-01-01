-- Lesson 01 | Column alias scope
-- ShopMart | PostgreSQL | All dates
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.

-- Filter groups using COUNT(*) and sort by its alias. Six customers placed more
-- than one order. Compare with errors/01_alias.sql.
SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM
    orders
GROUP BY
    customer_id
HAVING
    COUNT(*) > 1
ORDER BY
    total_orders DESC,
    customer_id;
