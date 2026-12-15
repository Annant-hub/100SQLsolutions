USE sql_interview_100;

-- Question 4
SELECT *
FROM products
WHERE price > 1000;

-- Question 5
SELECT *
FROM products
WHERE is_active=1;

-- Question 6
SELECT * 
FROM customers
WHERE city IN ("Mumbai","Delhi");

-- Queston 7
SELECT DISTINCT status 
FROM orders;

-- Question 8
SELECT * 
FROM products
ORDER BY price DESC, product_id ASC;
-- Question 9
SELECT *
FROM products
ORDER BY price ASC, product_id ASC
LIMIT 5;

-- Question 10
SELECT COUNT(*)
AS order_id FROM orders;
