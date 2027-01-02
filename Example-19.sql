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

--1. NOW() - Get current date and time
SELECT NOW() AS current_datetime;

--2. CURRENT_DATE() -Get current date
SELECT CURRENT_DATE AS today_date;

SELECT added_date, current_date, (CURRENT_DATE - added_date) AS Days_difference
FROM products;

--3. EXTRACT() - Extract parts of a Date
-- Extract the year, month, and day from the added_date column
SELECT product_name,
		EXTRACT(YEAR FROM added_date) AS Year_Added,
		EXTRACT(MONTH FROM added_date) AS Month_Added,
		EXTRACT(DAY FROM added_date) AS Date_Added
FROM products;

--4. AGE() - Calculate Age Between Dates
--Calculate the time difference between added_date, and today's date.
SELECT product_name,
	AGE(CURRENT_DATE, added_date) AS Age_since_added
FROM products;

--5. TO_CHAR() -Format dates as Strings
-- Format added_date in a custom format (DD-Mon-YYYY).
SELECT product_name,
	TO_CHAR(added_date, 'DD-Month-YYYY') AS Formate_Date
FROM products;

--6. DATE_PART() - Get specific date part
--Extract the day of the week from added_date.
SELECT product_name, added_date,
		DATE_PART('month', added_date) AS day_of_week
FROM products;

--7. DATE_TRUNC() - Truncate Date to Precision
-- Truncate added_date to the start of the month, week, day.
SELECT product_name, added_date,
		DATE_TRUNC('month', added_date) AS month_start,
		DATE_TRUNC('week', added_date) AS week_start,
		DATE_PART('isodow', added_date) AS day_of_week
FROM products;

--8. INTERVAL - Add or Substract time intervals
-- Add 6 month to the added_date.
SELECT product_name, added_date,
		added_date + INTERVAL '6 months' AS new_date
FROM products;

--9. CURRENT_TIME() - Get current time
--Retrieve only the current time.
SELECT CURRENT_TIME AS current_time;

--10. TO_DATE() - Convert String to date
-- Convert a string to a date formate.
SELECT TO_DATE('28-11-2026', 'DD-MM-YYYY') AS converted_date;


