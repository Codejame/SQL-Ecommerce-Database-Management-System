-- Transaction demonstrations
-- Requires InnoDB tables. Run after schema and sample data.
USE ecommerce_management;

-- 1. ROLLBACK: the temporary stock change is undone.
START TRANSACTION;
UPDATE products
SET stock_quantity = stock_quantity - 5
WHERE product_id = 1;
SELECT product_id, product_name, stock_quantity
FROM products WHERE product_id = 1;
ROLLBACK;
-- Verify that stock_quantity has returned to its original value.
SELECT product_id, product_name, stock_quantity
FROM products WHERE product_id = 1;

-- 2. COMMIT: a deliberate stock adjustment is made permanent.
START TRANSACTION;
UPDATE products
SET stock_quantity = stock_quantity + 2
WHERE product_id = 1;
COMMIT;
-- Verify the committed value.
SELECT product_id, product_name, stock_quantity
FROM products WHERE product_id = 1;

-- 3. Atomic multi-table example: create an order and its line item together.
-- The inserted customer and product IDs below exist in the supplied sample data.
START TRANSACTION;
INSERT INTO orders (customer_id, order_status, shipping_city)
VALUES (10, 'Pending', 'Guwahati');

SET @new_order_id = LAST_INSERT_ID();

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT @new_order_id, product_id, 1, unit_price
FROM products
WHERE product_id = 5;

-- If both inserts succeed, make both permanent.
COMMIT;

SELECT o.order_id, o.order_status, oi.product_id, oi.quantity, oi.unit_price
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_id = @new_order_id;
