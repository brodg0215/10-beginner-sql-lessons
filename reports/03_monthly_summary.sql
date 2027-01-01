-- Report 03 | Monthly summary
-- ShopMart | PostgreSQL | January 2025
-- Run setup/01_schema.sql and setup/02_sample_data.sql first.

-- Expect 17 orders, 11 completed, 3 cancelled and 3 pending. Five customers
-- purchased. Nine orders contribute $1,350 in known net revenue and two have
-- unknown revenue. Completion rate is 64.71%.
SELECT
    DATE_TRUNC('month', order_at)::DATE AS report_month,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE status = 'completed'
    ) AS completed_orders,
    COUNT(*) FILTER (
        WHERE status = 'cancelled'
    ) AS cancelled_orders,
    COUNT(*) FILTER (
        WHERE status = 'pending'
    ) AS pending_orders,
    COUNT(DISTINCT customer_id) FILTER (
        WHERE status = 'completed'
    ) AS unique_purchasing_customers,
    SUM(gross_value - discount_amount) FILTER (
        WHERE status = 'completed'
    ) AS total_known_net_revenue,
    COUNT(*) FILTER (
        WHERE status = 'completed'
        AND discount_amount IS NOT NULL
    ) AS known_revenue_orders,
    COUNT(*) FILTER (
        WHERE status = 'completed'
        AND discount_amount IS NULL
    ) AS unknown_revenue_orders,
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
    AND order_at < '2025-02-01'
GROUP BY
    report_month
ORDER BY
    report_month;
