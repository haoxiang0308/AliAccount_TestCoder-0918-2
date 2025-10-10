-- SQL Query to join USERS and ORDERS tables
SELECT
    u.user_id,
    u.username,
    u.email,
    o.order_id,
    o.product_name,
    o.order_date
FROM
    users u
JOIN
    orders o ON u.user_id = o.user_id;