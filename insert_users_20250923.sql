-- SQL query to insert data into users table
INSERT INTO users (id, username, email, created_at) 
VALUES 
(1, 'john_doe', 'john@example.com', NOW()),
(2, 'jane_smith', 'jane@example.com', NOW()),
(3, 'alice_wonder', 'alice@example.com', NOW());