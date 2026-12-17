USE sql_interview_100;

-- question no: 11

SELECT * FROM customers
WHERE city in ('delhi', 'mumbai')
ORDER BY customer_id asc, full_name asc;
