-- Top 10 states by order volume and revenue
SELECT
    customer_state,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(total_order_value), 2) AS total_revenue
FROM orders_master
GROUP BY customer_state
ORDER BY total_orders DESC
LIMIT 10;

-- Operational-priority states: meaningful volume + high lateness
SELECT
    customer_state,
    COUNT(DISTINCT order_id) AS delivered_orders,
    ROUND(SUM(total_order_value), 2) AS total_revenue,
    ROUND(AVG(delivery_days), 2) AS avg_delivery_days,
    ROUND(100.0 * AVG(CASE WHEN is_late_delivery = 1 THEN 1 ELSE 0 END), 2) AS late_delivery_rate,
    ROUND(AVG(avg_review_score), 2) AS avg_review_score
FROM orders_master
WHERE is_delivered = 1
GROUP BY customer_state
HAVING COUNT(DISTINCT order_id) >= 500
ORDER BY late_delivery_rate DESC, avg_delivery_days DESC;