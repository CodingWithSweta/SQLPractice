--Drop table
DROP TABLE IF EXISTS products;

--Create table products
CREATE TABLE products(
	product_id SERIAL PRIMARY KEY,
	product_name VARCHAR(100),
	category VARCHAR(50),
	price NUMERIC(10,2),
	quantity INT,
	added_date DATE,
	discount_rate NUMERIC(5,2)
);

--Insert data in products table
INSERT INTO products(product_name, category, price, quantity, added_date, discount_rate)
VALUES  ('Wireless Headphones', 'electronics', 24990.50 ,25, '2026-12-01' ,10.00),
		('Laptop', 'electronics', 58999, 12, '2026-12-02', 8.5),
		('Smartphone', 'electronics', 18999.00, 30, '2026-12-03', 12.00),
		('Office Chair', 'furniture', 64990.00, 18, '2026-12-04', 15.00),
		('Study Desk', 'furniture', 8999.88, 10, '2026-12-05', 7.5),
		('Printer', 'electronics', 7999.50, 8, '2026-12-06', 5.00),
		('Wireless Mouse', 'accessories', 799.10, 50, '2026-12-07', 10.00),
		('Mechanical Keyboard', 'accessories', 2199.00, 22, '2026-12-08', 12.5),
		('Bluetooth Speaker', 'electronics', 1599.00, 35, '2026-12-09', 8.00),
		('Laptop Stand', 'accessories', 1199.00, 28, '2026-12-10', 5.5),
		('Bookshelf', 'furniture', 4599.00, 14, '2026-12-11', 10.00);
		
SELECT * FROM products;	

--Total Quantity Available of all products
SELECT SUM(quantity) AS total_quantity
FROM products;

--Total quantity available of electronics category and price greater than 20000
SELECT SUM(quantity) AS quantity_of_ele
FROM products
WHERE category='electronics' AND price>=20000;

--Total number of products
SELECT COUNT(*) AS total_products
FROM products;

--count with condition
SELECT COUNT(*) AS total_products
FROM products
WHERE product_name LIKE '%phone%';

--Average price of products
SELECT AVG(price) AS average_price
FROM products;

--Average price of products with condition
SELECT AVG(price) AS average_price
FROM products
WHERE category='accessories' OR added_date > '2026-12-07';

--Maximum and Minimun price
SELECT MAX(price) AS max_price,
		MIN(price) AS min_price
FROM products;



