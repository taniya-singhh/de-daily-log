DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    city VARCHAR(50),
    signup_date DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id),
    product_category VARCHAR(50) NOT NULL,
    amount NUMERIC(10, 2) NOT NULL CHECK (amount > 0),
    status VARCHAR(20) NOT NULL DEFAULT 'COMPLETED',
    order_date DATE NOT NULL
);

INSERT INTO users (full_name, email, city, signup_date) VALUES
('Aarav Sharma', 'aarav@example.com', 'Kolkata', '2026-10-01'),
('Priya Nair', 'priya@example.com', 'Bengaluru', '2026-10-12'),
('Rohan Das', 'rohan@example.com', 'Kolkata', '2026-11-03'),
('Sneha Verma', 'sneha@example.com', 'Delhi', '2026-11-15'),
('Kabir Sen', 'kabir@example.com', 'Mumbai', '2026-12-01');

INSERT INTO orders (user_id, product_category, amount, status, order_date) VALUES
(1, 'Electronics', 14999.00, 'COMPLETED', '2026-11-05'),
(1, 'Books', 650.00, 'COMPLETED', '2026-11-20'),
(2, 'Electronics', 28500.00, 'COMPLETED', '2026-11-22'),
(2, 'Fashion', 2200.00, 'CANCELLED', '2026-11-25'),
(3, 'Books', 899.00, 'COMPLETED', '2026-12-02'),
(3, 'Electronics', 4500.00, 'COMPLETED', '2026-12-05'),
(4, 'Fashion', 3400.00, 'COMPLETED', '2026-12-08'),
(1, 'Fashion', 1999.00, 'COMPLETED', '2026-12-10');

-- Query 1: COMPLETED orders > 2000
SELECT order_id, user_id, product_category, amount, order_date
FROM orders
WHERE status = 'COMPLETED' AND amount > 2000
ORDER BY amount DESC;

-- Query 2: Total orders & revenue per category
SELECT product_category, COUNT(*) AS total_orders, SUM(amount) AS total_revenue
FROM orders
WHERE status = 'COMPLETED'
GROUP BY product_category
ORDER BY total_revenue DESC;

-- Query 3: Categories with revenue > 5000
SELECT product_category, COUNT(*) AS total_orders, SUM(amount) AS total_revenue
FROM orders
WHERE status = 'COMPLETED'
GROUP BY product_category
HAVING SUM(amount) > 5000
ORDER BY total_revenue DESC;



