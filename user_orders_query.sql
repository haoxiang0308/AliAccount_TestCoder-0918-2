-- SQL查询：连接用户表和订单表
-- 假设用户表为 users，订单表为 orders
-- 假设连接字段为 user_id

SELECT u.*, o.*
FROM users u
INNER JOIN orders o ON u.user_id = o.user_id;