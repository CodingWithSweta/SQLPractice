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

-- Get all the category in Uppercase
SELECT UPPER(category) AS Category_Capital
FROM products;

-- Get all the category in Lowercase
SELECT LOWER(category) AS Category_Capital
FROM products;

--Join Product_name and category text with hypen.
SELECT CONCAT(product_name, '-', category) AS product_details
FROM products;

--Extract the first 5 characters from product_name
SELECT SUBSTRING(product_name, 1,5) AS short_name
FROM products;

--Count length
SELECT product_name, LENGTH(product_name) AS Count_of_char
FROM products;

-- Remove leading and trailing spaces from string
SELECT LENGTH('    Laptop    ') AS Added_text;
SELECT LENGTH(TRIM('    Laptop    ')) AS Trimmed_text;

--Replace the word "phone" with "device" in product names
SELECT REPLACE(product_name, 'phone', 'device') AS new_name
FROM products;

-- Get the first 3 characters from category
SELECT LEFT(category, 3) AS Category_Left
FROM products;

-- Get the first 3 characters from category
SELECT RIGHT(category, 3) AS Category_Right
FROM products;







