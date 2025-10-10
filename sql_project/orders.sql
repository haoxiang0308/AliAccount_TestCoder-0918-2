-- This file represents the ORDERS table structure.
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    product_name VARCHAR(100),
    order_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Sample data for ORDERS
INSERT INTO orders (order_id, user_id, product_name, order_date) VALUES
(101, 1, 'Laptop', '2023-10-01'),
(102, 2, 'Mouse', '2023-10-02'),
(103, 1, 'Keyboard', '2023-10-03'),
(104, 3, 'Monitor', '2023-10-04');