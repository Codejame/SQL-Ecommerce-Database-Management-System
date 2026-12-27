# Execution Evidence Checklist

Capture genuine screenshots from your own MySQL 8.0+ session. Keep the SQL editor and result/output panel visible where possible.

1. **Database creation:** run `SHOW DATABASES;` and show `ecommerce_management`.
2. **Table creation:** run `USE ecommerce_management; SHOW TABLES;`.
3. **Table structures:** show `DESCRIBE customers;`, `DESCRIBE products;`, `DESCRIBE orders;`, `DESCRIBE order_items;`, and `DESCRIBE payments;` (multiple screenshots are fine).
4. **Sample data:** show row counts for all six tables using the UNION query in README.
5. **Joins/reports:** show customer order history and product-wise sales results.
6. **Aggregates/grouping:** show total successful payment revenue and category-wise sales.
7. **Subqueries:** show products above average price and customers above average order count.
8. **Transactions:** show the stock value before/after `ROLLBACK`, then the committed value after `COMMIT`.
9. **Constraints:** optionally demonstrate a rejected duplicate email or invalid foreign key in a separate test; do not leave invalid test data in the database.

Use only fictional/sample data. Do not expose database passwords, access tokens, personal data or unrelated desktop information in screenshots.
