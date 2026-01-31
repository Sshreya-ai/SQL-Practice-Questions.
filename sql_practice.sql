#Assumed Tables
customers(customer_id, customer_name, city)
orders(order_id, customer_id, product_name, category, amount, order_date)

#1️⃣ Display customer_name, product_name, and amount using INNER JOIN
SELECT c.customer_name, o.product_name, o.amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

#2️⃣ Display customers who belong to Delhi
SELECT *
FROM customers
WHERE city = 'Delhi';

#3️⃣ Display total amount of all orders
SELECT SUM(amount) AS total_amount
FROM orders;

#4️⃣ Display all orders placed after '2024-04-15'
SELECT *
FROM orders
WHERE order_date > '2024-04-15';

#5️⃣ Display customer-wise total spending
SELECT c.customer_name, SUM(o.amount) AS total_spent
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

#6️⃣ Display all distinct product categories
SELECT DISTINCT category
FROM orders;

#7️⃣ Display customers who have not placed any order
SELECT c.customer_name
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

#8️⃣ Display highest order amount
SELECT MAX(amount) AS highest_order
FROM orders;

# 9 Display customer_name, city, product_name, and amount using JOIN
SELECT c.customer_name, c.city, o.product_name, o.amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

#10Display number of customers in each city
SELECT city, COUNT(customer_id) AS no_of_customers
FROM customers
GROUP BY city;

#11 Display all customers and their orders
SELECT c.customer_name, o.product_name, o.amount, o.order_date
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;
