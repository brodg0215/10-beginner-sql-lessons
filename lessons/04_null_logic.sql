-- Lesson 04 | NULL and three-valued logic
-- ShopMart | PostgreSQL | All dates
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.
-- Run each statement separately to inspect its result.

-- 1. The five results are TRUE, FALSE, UNKNOWN, UNKNOWN and TRUE. Clients may
-- display UNKNOWN as a blank or NULL.
SELECT 8 = 8;
SELECT 5 = 10;
SELECT NULL = NULL;
SELECT NULL <> 17;
SELECT NULL IS NULL;

-- 2. Intentional mistake. Equality with NULL evaluates to UNKNOWN, so no rows
-- pass the filter.
SELECT
    order_id,
    discount_amount
FROM
    orders
WHERE
    discount_amount = NULL;

-- 3. IS NULL finds seven missing discounts. A recorded zero is a known value.
SELECT
    order_id,
    discount_amount
FROM
    orders
WHERE
    discount_amount IS NULL;
