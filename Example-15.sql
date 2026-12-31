--Drop the table students_2025 .
DROP TABLE IF EXISTS students_2025;

--Create table students_2025 .
CREATE TABLE students_2025(
	student_id INT PRIMARY KEY,
	student_name VARCHAR(100),
	course VARCHAR(50)
);

SELECT * FROM students_2025;

--Inserting data in table students_2025 .
INSERT INTO students_2025(	student_id,student_name,course)
VALUES
	(1, 'Aarav Sharma','Computer Science'),
	(2, 'Ishita Verma', 'Mechanical Engineering'),
	(3, 'Kabir Patel', 'Electronic'),
	(4, 'Ananya Desai', 'Civil Engineering'),
	(5, 'Rahul Kumar', 'Computer Science');

--Drop table students_2026 .
DROP TABLE IF EXISTS students_2026;

--Create table students_2026 .
CREATE TABLE students_2026(
	student_id INT PRIMARY KEY,
	student_name VARCHAR(100),
	course VARCHAR(50)
);

SELECT * FROM students_2026;
	
--Inserting data in table students_2026 .
INSERT INTO students_2026(	student_id,student_name,course)
VALUES
	(3, 'Kabir Patel', 'Electronic'),   -- Same as students_2025
	(4, 'Ananya Desai', 'Civil Engineering'),    -- Same as students_2025
	(5, 'Mira Rao', 'Computer Science'),
	(6, 'Vikram Singh', 'Mathematics'),
	(7, 'Sanya Kapoor', 'Physics');

SELECT * FROM students_2026;

--UNION-- Combines results, removes duplicates
SELECT student_name, course
FROM students_2025
UNION
SELECT student_name, course
FROM students_2026;

--UNION ALL - Combines results, keep duplicates
SELECT student_name, course
FROM students_2025
UNION ALL
SELECT student_name, course
FROM students_2026;

--INTERSECT -Returns common results in both table
SELECT student_name, course
FROM students_2025
INTERSECT
SELECT student_name, course
FROM students_2026;

--EXCEPT -- Returns results in the first table but not in the second
SELECT student_name, course
FROM students_2025
EXCEPT
SELECT student_name, course
FROM students_2026;







