-- On-time vs late delivery review score comparison
SELECT
    CASE
        WHEN is_late_delivery = 1 THEN 'Late Delivery'
        ELSE 'On-Time Delivery'
    END AS delivery_status,
    ROUND(AVG(avg_review_score), 2) AS avg_review_score,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders_master
WHERE avg_review_score IS NOT NULL
GROUP BY is_late_delivery
ORDER BY avg_review_score DESC;

-- Monthly revenue trend
SELECT
    purchase_year_month,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(total_order_value), 2) AS total_revenue
FROM orders_master
GROUP BY purchase_year_month
ORDER BY purchase_year_month;