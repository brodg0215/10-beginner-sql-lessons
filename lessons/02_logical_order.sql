-- Lesson 02 | Logical query processing
-- ShopMart | PostgreSQL | January 2025
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.
-- Run each statement separately to inspect its result.

-- 1. Filter in ON to keep every customer. Expect 18 rows, including one for
-- customer 105 with no matching order.
SELECT
    c.*,
    o.order_id,
    o.order_at,
    o.status,
    o.gross_value,
    o.discount_amount
FROM
    customers c
LEFT JOIN
    orders o
ON
    c.customer_id = o.customer_id
    AND o.order_at >= '2025-01-01'
    AND o.order_at < '2025-02-01'
ORDER BY
    c.customer_id,
    o.order_id;

-- 2. Move the filter to WHERE. The date comparisons exclude the unmatched row,
-- leaving 17 orders from seven customers.
SELECT
    c.*,
    o.order_id,
    o.order_at,
    o.status,
    o.gross_value,
    o.discount_amount
FROM
    customers c
LEFT JOIN
    orders o
ON
    c.customer_id = o.customer_id
WHERE
    o.order_at >= '2025-01-01'
    AND o.order_at < '2025-02-01'
ORDER BY
    c.customer_id,
    o.order_id;
