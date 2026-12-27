# SQL-Based E-Commerce Database Management System

**Database:** `ecommerce_management`  
**DBMS:** MySQL 8.0+  
**Storage engine:** InnoDB

## 1. Project overview

This project models a small online store. It stores customers, product categories, products, customer orders, order line items and payment records. The SQL is split into ordered scripts so the database can be recreated and tested.

## 2. Files

| File | Purpose |
|---|---|
| `01_schema.sql` | Creates the database, six tables, constraints and indexes |
| `02_sample_data.sql` | Inserts realistic fictional test data |
| `03_business_queries.sql` | CRUD, filtering, sorting, aggregates, grouping, joins, subqueries and reports |
| `04_transactions.sql` | Demonstrates `START TRANSACTION`, `COMMIT` and `ROLLBACK` |
| `EVIDENCE_CHECKLIST.md` | Screenshots to capture in MySQL Workbench or another MySQL client |

## 3. Database design and relationships

- **customers → orders:** one customer can place many orders; each order belongs to one customer.
- **categories → products:** one category can contain many products; each product belongs to one category.
- **orders → order_items:** one order contains one or more line items.
- **products → order_items:** a product can appear in many order items.
- **orders → payments:** an order can have payment records; this design allows payment attempts/refunds to be recorded separately.

`order_items.unit_price` stores the price at the time of purchase. This preserves historical order values if the current product price changes.

## 4. Constraints and indexes

Primary keys uniquely identify rows. Foreign keys enforce valid relationships. `NOT NULL`, `UNIQUE`, `CHECK`, and `ENUM` constraints validate important fields. InnoDB supports transactional changes and foreign-key enforcement.

Indexes are added to common join and filter columns: product category/name, order customer/date/status, order-item product, and payment order/status. Indexes improve many reads but consume storage and add some write overhead; actual performance should be evaluated with `EXPLAIN` and representative data.

## 5. How to run

Run scripts in this order using MySQL Workbench, the MySQL command-line client, or another MySQL 8.0-compatible client:

1. `01_schema.sql`
2. `02_sample_data.sql`
3. `03_business_queries.sql`
4. `04_transactions.sql`

Command-line example from the project directory:

```bash
mysql -u YOUR_USERNAME -p < 01_schema.sql
mysql -u YOUR_USERNAME -p < 02_sample_data.sql
mysql -u YOUR_USERNAME -p < 03_business_queries.sql
mysql -u YOUR_USERNAME -p < 04_transactions.sql
```

Replace `YOUR_USERNAME` with your local MySQL account. Do not put a password in the command, SQL files, screenshots or public repository.

The schema script drops and recreates the six project tables. Do not run it against a database containing data you need to keep.

## 6. Business reports included

The query script includes:
- Customer order history with line totals.
- Product-wise units sold and gross line sales.
- Total successful payment revenue.
- Category-wise sales.
- Top five products by units sold.
- Customers with no orders.
- Orders with payment details.
- Monthly successful payment revenue.

**Metric definitions:** gross sales are calculated from order-item quantity × recorded unit price, with cancelled orders excluded in the sales reports. Successful payment revenue is the sum of payments marked `Successful`; pending, failed and refunded records are excluded. These measures can differ because an order may be unpaid, partially paid, refunded or cancelled.

## 7. Validation and checks

After running the scripts, verify:
- Six tables exist in `ecommerce_management`.
- Sample rows exist in all six tables.
- Duplicate customer emails and SKUs are rejected.
- An order referencing a nonexistent customer is rejected.
- A zero quantity order item is rejected.
- The rollback test restores the original product stock.
- The commit test permanently increases the selected stock by two.
- The final transaction creates an order and its order item together.

Useful checks:

```sql
USE ecommerce_management;
SHOW TABLES;
DESCRIBE customers;
DESCRIBE products;
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'categories', COUNT(*) FROM categories
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'payments', COUNT(*) FROM payments;
```

## 8. Limitations and possible extensions

This is an educational sample, not a production commerce platform. Data is fictional. It does not implement authentication, authorization, shipping providers, tax calculation, inventory reservation/concurrency control, discount rules, multi-currency support or a full refund ledger. The sample has a modest number of records, so it demonstrates indexing but does not prove performance improvements at scale. The scripts target MySQL 8.0+ because they use enforced `CHECK` constraints and MySQL-specific `ENUM`/date functions.

The scripts are provided for reproducible execution. Capture your own screenshots after running them in your MySQL environment; screenshots are not fabricated or included as if execution had been independently verified.
