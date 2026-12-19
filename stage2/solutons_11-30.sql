USE sql_interview_100;

-- question no: 11

SELECT * FROM customers
WHERE city in ('delhi', 'mumbai')
ORDER BY customer_id asc, full_name asc;


-- question no:12

SELECT * FROM products
WHERE is_active=1 
AND price BETWEEN 500 AND 1500 
AND stock_quantity > 0 
ORDER BY price desc, product_id asc;


-- question no: 13

SELECT * FROM orders 
WHERE status IN ('placed', 'shipped')
AND shipping_fee > 0.00 
ORDER BY order_id asc, customer_id;

-- question no: 14

SELECT * FROM products
WHERE product_name LIKE "%Book";

SELECT * FROM customers
WHERE full_name LIKE "a%";

-- question no: 15

SELECT * FROM customers
WHERE phone is NULL and referred_by is NULL;

-- question no: 16

SELECT DISTINCT city 
FROM customers
ORDER BY city ASC;

SELECT COUNT(DISTINCT city) FROM customers;

-- question no: 17

SELECT * FROM products
WHERE is_active =1
ORDER BY price DESC, product_id ASC
LIMIT 5 OFFSET 5;

-- question no: 18

SELECT * FROM orders 
WHERE ordered_at>='2025-01-01 00:00:00' 
AND ordered_at <'2025-02-01 00:00:00';
