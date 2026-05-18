-- Top 10 categories by revenue
SELECT
    product_category_name_english,
    COUNT(order_item_id) AS total_items_sold,
    ROUND(SUM(item_total_value), 2) AS total_category_revenue,
    ROUND(AVG(price), 2) AS avg_item_price,
    ROUND(AVG(freight_value), 2) AS avg_freight_value
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id
GROUP BY product_category_name_english
ORDER BY total_category_revenue DESC
LIMIT 10;

-- High-revenue categories with below-4.0 review scores
SELECT
    p.product_category_name_english,
    COUNT(oi.order_item_id) AS total_items_sold,
    ROUND(SUM(oi.item_total_value), 2) AS total_category_revenue,
    ROUND(AVG(om.avg_review_score), 2) AS avg_review_score
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN orders_master om
    ON oi.order_id = om.order_id
GROUP BY p.product_category_name_english
HAVING COUNT(oi.order_item_id) >= 1000
   AND AVG(om.avg_review_score) < 4.0
ORDER BY total_category_revenue DESC, avg_review_score ASC;