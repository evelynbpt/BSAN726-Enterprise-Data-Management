-- Adapted from my restaurant analysis. The sample records are fictional.
WITH customers AS (
    SELECT 1 AS customer_id, 'Sam' AS customer_name
    UNION ALL SELECT 2, 'Alex'
    UNION ALL SELECT 3, 'Sam'
), orders AS (
    SELECT 101 AS order_id, 1 AS customer_id, 'A' AS restaurant_id
    UNION ALL SELECT 102, 1, 'A'
    UNION ALL SELECT 103, 1, 'B'
    UNION ALL SELECT 104, 2, 'C'
)
SELECT c.customer_id, c.customer_name,
       COUNT(o.order_id) AS orders_placed,
       COUNT(DISTINCT o.restaurant_id) AS different_restaurants
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY c.customer_id;
