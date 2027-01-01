-- Error example 03 | Lesson 03 | Aggregates in WHERE
-- ShopMart | PostgreSQL
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.

-- Intentional error. Run separately outside a transaction. Expect SQLSTATE
-- 42803 because WHERE filters rows before grouping. Use HAVING for conditions
-- on group counts.
SELECT
    customer_id,
    COUNT(*)
FROM
    orders
WHERE
    COUNT(*) > 0
GROUP BY
    customer_id;
