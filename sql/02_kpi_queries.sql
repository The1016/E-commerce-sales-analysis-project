-- Total revenue
SELECT ROUND(SUM(total_order_value), 2) AS total_revenue
FROM orders_master;

-- Total orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM orders_master;

-- Average order value
SELECT ROUND(SUM(total_order_value) / COUNT(DISTINCT order_id), 2) AS average_order_value
FROM orders_master;

-- Average review score
SELECT ROUND(AVG(avg_review_score), 2) AS average_review_score
FROM orders_master
WHERE avg_review_score IS NOT NULL;

-- Late delivery rate
SELECT ROUND(100.0 * AVG(CASE WHEN is_late_delivery = 1 THEN 1 ELSE 0 END), 2) AS late_delivery_rate_pct
FROM orders_master
WHERE is_delivered = 1;

-- Average delivery days
SELECT ROUND(AVG(delivery_days), 2) AS average_delivery_days
FROM orders_master
WHERE is_delivered = 1;