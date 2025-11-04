-- Query 1: Retrieve all users
SELECT * FROM users;

-- Query 2: Retrieve all calculations
SELECT * FROM calculations;

-- Query 3: Join users and calculations
SELECT u.username, c.operation, c.operand_a, c.operand_b, c.result
FROM calculations c
JOIN users u ON c.user_id = u.id;
