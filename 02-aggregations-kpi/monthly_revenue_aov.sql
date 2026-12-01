-- Business question:
--   What is the monthly revenue and average order value (AOV)?
--
-- Tables: orders(order_id, customer_id, order_date, amount)

SELECT
    DATE_TRUNC('month', order_date)      AS month,
    COUNT(*)                             AS orders_count,
    SUM(amount)                          AS revenue,
    ROUND(AVG(amount), 2)                AS avg_order_value
FROM orders
GROUP BY 1
ORDER BY 1;

-- Insight:
--   (describe the trend: growth/decline, seasonality, what to check next)
