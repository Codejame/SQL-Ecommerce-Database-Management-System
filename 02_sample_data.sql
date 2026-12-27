-- Sample data for ecommerce_management
USE ecommerce_management;

INSERT INTO customers
(first_name, last_name, email, phone, city, state) VALUES
('Aarav','Sharma','aarav.sharma@example.com','9000000001','Kolkata','West Bengal'),
('Diya','Sen','diya.sen@example.com','9000000002','Howrah','West Bengal'),
('Rohan','Das','rohan.das@example.com','9000000003','Durgapur','West Bengal'),
('Ananya','Roy','ananya.roy@example.com','9000000004','Siliguri','West Bengal'),
('Ishaan','Gupta','ishaan.gupta@example.com','9000000005','Bhubaneswar','Odisha'),
('Mira','Banerjee','mira.banerjee@example.com','9000000006','Kolkata','West Bengal'),
('Kabir','Khan','kabir.khan@example.com','9000000007','Ranchi','Jharkhand'),
('Tara','Mukherjee','tara.mukherjee@example.com','9000000008','Patna','Bihar'),
('Neel','Chatterjee','neel.chatterjee@example.com','9000000009','Kolkata','West Bengal'),
('Sara','Dutta','sara.dutta@example.com','9000000010','Guwahati','Assam'),
('Arjun','Paul','arjun.paul@example.com','9000000011','Kolkata','West Bengal');

INSERT INTO categories (category_name, description) VALUES
('Electronics','Electronic devices and accessories'),
('Books','Printed books and learning material'),
('Home & Kitchen','Home appliances and kitchen essentials'),
('Fashion','Clothing and accessories'),
('Sports','Sports and fitness equipment');

INSERT INTO products
(category_id, product_name, sku, unit_price, stock_quantity) VALUES
(1,'Wireless Mouse','ELEC-001',699.00,80),
(1,'Mechanical Keyboard','ELEC-002',2499.00,35),
(1,'USB-C Hub','ELEC-003',1499.00,50),
(1,'Bluetooth Headphones','ELEC-004',3299.00,25),
(2,'SQL Fundamentals','BOOK-001',599.00,100),
(2,'Learning Python','BOOK-002',749.00,70),
(2,'Database Design Guide','BOOK-003',899.00,45),
(3,'Insulated Water Bottle','HOME-001',499.00,90),
(3,'Electric Kettle','HOME-002',1299.00,30),
(3,'Desk Lamp','HOME-003',999.00,40),
(4,'Cotton T-Shirt','FASH-001',499.00,120),
(4,'Everyday Backpack','FASH-002',1199.00,55),
(5,'Yoga Mat','SPORT-001',899.00,60),
(5,'Resistance Bands','SPORT-002',399.00,75),
(5,'Football','SPORT-003',799.00,40);

INSERT INTO orders
(customer_id, order_date, order_status, shipping_city) VALUES
(1,'2026-01-05 10:15:00','Delivered','Kolkata'),
(2,'2026-01-07 12:30:00','Delivered','Howrah'),
(3,'2026-01-09 09:20:00','Shipped','Durgapur'),
(1,'2026-01-12 16:45:00','Delivered','Kolkata'),
(4,'2026-01-15 11:10:00','Processing','Siliguri'),
(5,'2026-01-18 14:00:00','Delivered','Bhubaneswar'),
(6,'2026-01-20 17:25:00','Pending','Kolkata'),
(2,'2026-01-22 13:05:00','Delivered','Howrah'),
(7,'2026-01-25 10:40:00','Cancelled','Ranchi'),
(8,'2026-01-28 15:15:00','Shipped','Patna'),
(3,'2026-02-02 12:00:00','Delivered','Durgapur'),
(9,'2026-02-04 18:10:00','Delivered','Kolkata');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,1,2,699.00),(1,5,1,599.00),
(2,8,2,499.00),(2,11,1,499.00),
(3,2,1,2499.00),(3,3,1,1499.00),
(4,4,1,3299.00),(4,7,1,899.00),
(5,9,1,1299.00),(5,10,1,999.00),
(6,6,2,749.00),(6,13,1,899.00),
(7,12,1,1199.00),
(8,14,2,399.00),(8,15,1,799.00),
(9,1,1,699.00),
(10,3,1,1499.00),(10,8,1,499.00),
(11,5,2,599.00),(11,2,1,2499.00),
(12,4,1,3299.00),(12,11,2,499.00);

INSERT INTO payments
(order_id, payment_date, amount, payment_method, payment_status, transaction_ref) VALUES
(1,'2026-01-05 10:20:00',1997.00,'UPI','Successful','TXN-2026-0001'),
(2,'2026-01-07 12:35:00',1497.00,'Card','Successful','TXN-2026-0002'),
(3,'2026-01-09 09:25:00',3998.00,'Net Banking','Successful','TXN-2026-0003'),
(4,'2026-01-12 16:50:00',4198.00,'UPI','Successful','TXN-2026-0004'),
(5,'2026-01-15 11:15:00',2298.00,'Card','Pending','TXN-2026-0005'),
(6,'2026-01-18 14:05:00',2397.00,'Wallet','Successful','TXN-2026-0006'),
(7,'2026-01-20 17:30:00',1199.00,'UPI','Pending','TXN-2026-0007'),
(8,'2026-01-22 13:10:00',1597.00,'UPI','Successful','TXN-2026-0008'),
(9,'2026-01-25 10:45:00',699.00,'Card','Refunded','TXN-2026-0009'),
(10,'2026-01-28 15:20:00',1998.00,'Cash on Delivery','Pending','TXN-2026-0010'),
(11,'2026-02-02 12:05:00',3697.00,'Card','Successful','TXN-2026-0011'),
(12,'2026-02-04 18:15:00',4297.00,'UPI','Successful','TXN-2026-0012');
