-- Synthetic data only. Use a local practice SQLite database.
CREATE TABLE products(id INTEGER PRIMARY KEY,name TEXT,price REAL);
CREATE TABLE orders(id INTEGER PRIMARY KEY,region TEXT,total_amount REAL);
CREATE TABLE customers(id INTEGER PRIMARY KEY,name TEXT,total_spent REAL);
INSERT INTO products VALUES(1,'Sample book',600),(2,'Sample pen',100),(3,'Sample bag',1200);
INSERT INTO orders VALUES(1,'West',1000),(2,'East',700),(3,'West',300);
INSERT INTO customers VALUES(1,'Sample A',900),(2,'Sample B',1800);
-- Write the five answers below.

-- Query 1: Find products priced above 500
SELECT *
FROM products
WHERE price > 500;

-- Query 2: Count orders from West region
SELECT COUNT(*)
FROM orders
WHERE region = 'West';

-- Query 3: Sum order revenue
SELECT SUM(total_amount)
FROM orders;

-- Query 4: List customers by spending (highest first)
SELECT *
FROM customers
ORDER BY total_spent DESC;

-- Query 5: Calculate average product price
SELECT AVG(price)
FROM products;





-- OUTPUT :

-- Query 1:
-- Sample book | 600
-- Sample bag  | 1200

-- Query 2:
-- 2

-- Query 3:
-- 2000.0

-- Query 4:
-- Sample B | 1800
-- Sample A | 900

-- Query 5:
-- 633.3333333333334
