-- Query 1: INNER JOIN (only users with orders)
SELECT u.full_name, o.product_category, o.amount
FROM users u
INNER JOIN orders o ON u.user_id = o.user_id;

-- Query 2: LEFT JOIN (all users, including 0-order users)
SELECT u.full_name, o.product_category, o.amount
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id;

-- Query 3: Users with zero orders
SELECT u.full_name, u.email, u.city
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id
WHERE o.order_id IS NULL;

-- Query 4: Total completed spend per user (replacing NULL with 0)
SELECT 
    u.full_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.amount), 0) AS total_spent
FROM users u
LEFT JOIN orders o 
    ON u.user_id = o.user_id 
    AND o.status = 'COMPLETED'
GROUP BY u.user_id, u.full_name
ORDER BY total_spent DESC;
