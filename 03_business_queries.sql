-- Query collection and business reports
USE ecommerce_management;

-- A. Basic retrieval, filtering, sorting and pagination
SELECT * FROM products;
SELECT product_name, unit_price FROM products WHERE unit_price BETWEEN 500 AND 1500;
SELECT * FROM orders WHERE order_status IN ('Pending','Processing') ORDER BY order_date DESC;
SELECT * FROM products WHERE product_name LIKE '%book%' ORDER BY unit_price DESC;
SELECT * FROM products ORDER BY unit_price DESC LIMIT 5;

-- B. CRUD demonstrations (run the UPDATE/DELETE examples deliberately).
-- Create
INSERT INTO categories (category_name, description)
VALUES ('Clearance','Temporary clearance category');
-- Read
SELECT * FROM categories WHERE category_name = 'Clearance';
-- Update
UPDATE categories SET description = 'Discounted clearance products'
WHERE category_name = 'Clearance';
-- Delete
DELETE FROM categories WHERE category_name = 'Clearance';

-- Safe product update example; restores original value in a later statement.
UPDATE products SET unit_price = unit_price * 1.00 WHERE product_id = 1;

-- C. Aggregate functions
SELECT COUNT(*) AS total_customers FROM customers;
SELECT SUM(stock_quantity) AS total_units_in_stock FROM products;
SELECT ROUND(AVG(unit_price),2) AS average_product_price FROM products;
SELECT MIN(unit_price) AS lowest_price, MAX(unit_price) AS highest_price FROM products;

-- D. GROUP BY and HAVING
SELECT order_status, COUNT(*) AS order_count
FROM orders GROUP BY order_status ORDER BY order_count DESC;

SELECT category_id, COUNT(*) AS product_count, ROUND(AVG(unit_price),2) AS avg_price
FROM products GROUP BY category_id HAVING COUNT(*) >= 2;

-- E. INNER JOIN: customer order history
SELECT c.customer_id,
       CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       o.order_id, o.order_date, o.order_status,
       SUM(oi.quantity * oi.unit_price) AS order_total
FROM customers c
INNER JOIN orders o ON o.customer_id = c.customer_id
INNER JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, customer_name, o.order_id, o.order_date, o.order_status
ORDER BY o.order_date DESC;

-- F. LEFT JOIN: customers who have never placed an order
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS customer_name, c.email
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- G. Product-wise sales (units and gross line value)
SELECT p.product_id, p.product_name,
       COALESCE(SUM(CASE WHEN o.order_id IS NOT NULL THEN oi.quantity ELSE 0 END),0) AS units_sold,
       COALESCE(SUM(CASE WHEN o.order_id IS NOT NULL
                         THEN oi.quantity * oi.unit_price ELSE 0 END),0.00) AS gross_sales
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.product_id
LEFT JOIN orders o ON o.order_id = oi.order_id AND o.order_status <> 'Cancelled'
GROUP BY p.product_id, p.product_name
ORDER BY gross_sales DESC;

-- H. Total revenue from successful payments only.
-- This is cash received, not gross order value; excludes pending/failed/refunded payments.
SELECT COALESCE(SUM(amount),0.00) AS total_successful_payment_revenue
FROM payments WHERE payment_status = 'Successful';

-- I. Category-wise product sales (exclude cancelled orders)
SELECT c.category_name,
       SUM(oi.quantity) AS units_sold,
       SUM(oi.quantity * oi.unit_price) AS gross_sales
FROM categories c
JOIN products p ON p.category_id = c.category_id
JOIN order_items oi ON oi.product_id = p.product_id
JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.category_id, c.category_name
ORDER BY gross_sales DESC;

-- J. Top-selling products by units sold (exclude cancelled orders)
SELECT p.product_name, SUM(oi.quantity) AS units_sold
FROM products p
JOIN order_items oi ON oi.product_id = p.product_id
JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_status <> 'Cancelled'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC, p.product_name
LIMIT 5;

-- K. Orders with payment details (LEFT JOIN keeps orders without a payment)
SELECT o.order_id, o.order_date, o.order_status,
       CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       p.amount, p.payment_method, p.payment_status, p.transaction_ref
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN payments p ON p.order_id = o.order_id
ORDER BY o.order_date;

-- L. Subquery: products priced above the overall average
SELECT product_name, unit_price
FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products)
ORDER BY unit_price DESC;

-- M. Subquery: customers whose number of orders exceeds the average orders per customer
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, customer_name
HAVING COUNT(o.order_id) > (
    SELECT AVG(order_count)
    FROM (
        SELECT COUNT(*) AS order_count
        FROM orders
        GROUP BY customer_id
    ) AS customer_order_counts
);

-- N. Business report: monthly successful payment revenue
SELECT DATE_FORMAT(payment_date,'%Y-%m') AS revenue_month,
       SUM(amount) AS successful_revenue
FROM payments
WHERE payment_status = 'Successful'
GROUP BY DATE_FORMAT(payment_date,'%Y-%m')
ORDER BY revenue_month;
