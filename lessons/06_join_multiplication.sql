-- Lesson 06 | Row multiplication in joins
-- ShopMart | PostgreSQL | January 2025 and all dates
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.
-- Run each statement separately to inspect its result.

-- 1. Inspect the 21 joined rows. Order 1004 repeats its $200 gross value on
-- three lines containing 1, 1 and 3 units.
SELECT
    o.order_id,
    o.customer_id,
    o.gross_value,
    oi.item_id,
    oi.quantity
FROM
    orders o
LEFT JOIN
    order_items oi
ON
    o.order_id = oi.order_id
WHERE
    o.status = 'completed'
    AND o.order_at >= '2025-01-01'
    AND o.order_at < '2025-02-01'
ORDER BY
    o.order_id,
    oi.item_id;

-- 2. Intentional overcount. The join reports 21 orders and $3,475 instead of 11
-- and $1,645. The quantity sum of 29 is correct at line-item level.
SELECT
    COUNT(o.order_id) AS completed_orders,
    SUM(o.gross_value) AS total_gross_revenue,
    SUM(oi.quantity) AS total_item_quantity
FROM
    orders o
LEFT JOIN
    order_items oi
ON
    o.order_id = oi.order_id
WHERE
    o.status = 'completed'
    AND o.order_at >= '2025-01-01'
    AND o.order_at < '2025-02-01';

-- 3. Across all dates and statuses, aggregate to 20 orders before joining.
-- Order 1004 now has one row with 5 units. See reports/02_completed_orders.sql
-- for the full join.
WITH order_quantities AS (
    SELECT
        order_id,
        SUM(quantity) AS items_in_order
    FROM
        order_items
    GROUP BY
        order_id
)
SELECT
    order_id,
    items_in_order
FROM
    order_quantities
ORDER BY
    order_id;
