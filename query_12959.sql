SELECT u.user_id, u.username, o.order_id, o.order_date, o.total FROM users u INNER JOIN orders o ON u.user_id = o.user_id;
