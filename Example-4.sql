DROP TABLE IF EXISTS users;

--Create table with Constraints & Data Type in Table
CREATE TABLE users(
	user_id INT PRIMARY KEY,
	name VARCHAR(50) NOT NULL,
	email VARCHAR(100) UNIQUE,
	age INTEGER CHECK (age>= 18),
	reg_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM users;

-- Inserting data into table
INSERT INTO users ( user_id, name, email, age)
	VALUES (1,'Johan Doe','johan.deo@example.com',25);

-- Inserting data into table and check constrains how to work
INSERT INTO users ( user_id, name, email, age)
	VALUES (2,'Johan Doe','johan.deo0@example.com',35);



	