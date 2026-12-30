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

-- question no: 19

SELECT
    *,
    quantity * unit_price AS subtotal_before_discount,
    (quantity * unit_price) - discount_amount AS line_sales_after_discount
FROM order_items
WHERE order_id = 4
ORDER BY order_item_id;

-- question no: 20 

SELECT
	product_id,
	category_id,
	product_name,
	price, 
	stock_quantity,
	CASE
		WHEN stock_quantity =0 THEN 'out_of_stock'
		WHEN stock_quantity >0 AND stock_quantity <= 20 THEN 'low_stock'
		ELSE 'in_stock'
	END AS stock
FROM products;

-- question no: 21

SELECT 
	customer_id, 
	full_name,
	phone,
	CASE
		WHEN phone IS NULL or phone='' then 'not provided'
		ELSE phone
	END AS phone
FROM customers;

-- question no: 22

SELECT 
	customer_id,
	LOWER(substring_index(email,"@",-1)) as domain,
	CHAR_LENGTH(full_name) as full_name_length
FROM customers;

-- question no: 23
SELECT 
	order_id,
	customer_id, 
	status, 
	datediff(delivered_at, ordered_at) AS date_diff
	FROM orders 
	WHERE datediff(delivered_at, ordered_at) >5 AND status='delivered';

-- question no: 24

SELECT 
	product_id, 
	category_id, 
	product_name, 
	price
	FROM products
	WHERE is_active=1 AND (price<500 OR stock_quantity=0);

-- question no: 25

SELECT product_id, product_name
FROM products
WHERE is_active = 1
  AND product_name NOT LIKE '%book%'
ORDER BY product_id ASC;

-- question no: 26

SELECT
	product_id, 
	product_name,
	category_id, 
	price, 
	is_active 
	FROM products WHERE (category_id NOT IN (1,2) AND is_active = 1) 
	ORDER BY product_id ASC;

-- question no: 27

SELECT 
	product_id, 
	category_id, 
	product_name, 
	stock_quantity 
FROM products 
WHERE 
	stock_quantity not between 10 and 50;

-- question no: 28
SELECT customer_id, full_name 
FROM customers 
WHERE full_name LIKE '_a%';

-- question no: 29

SELECT
	order_id, 
	ordered_at, 
	shipped_at 
FROM orders 
WHERE status='shipped' AND employee_id IS NOT NULL;

-- question no: 30

SELECT
	customer_id, 
	full_name, 
	city, 
	phone 
FROM customers 
WHERE city <> 'Delhi' AND phone IS NULL;

	
