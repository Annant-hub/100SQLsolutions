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
