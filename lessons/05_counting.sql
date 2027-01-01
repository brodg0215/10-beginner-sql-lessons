-- Lesson 05 | Counting rows and values
-- ShopMart | PostgreSQL | January 2025
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.

-- Expect 18 joined rows, 17 non-null statuses and 3 distinct statuses. Only
-- COUNT(*) includes the unmatched row for customer 105.
SELECT
    COUNT(*) AS count_star,
    COUNT(o.status) AS count_status,
    COUNT(DISTINCT o.status) AS count_distinct_status
FROM
    customers c
LEFT JOIN
    orders o
ON
    c.customer_id = o.customer_id
    AND o.order_at >= '2025-01-01'
    AND o.order_at < '2025-02-01';
