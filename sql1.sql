-- SHOW DATABASES;
-- USE Practice;


-- SELECT *, ROW_NUMBER() OVER(PARTITION BY country ORDER BY age) 
-- AS row_num FROM Customers;

-- SELECT *, age - LAG(age) OVER(ORDER BY customer_id) 
-- AS ageDifference 
-- FROM Customers;

-- SELECT *, RANK() OVER(ORDER BY age DESC) AS rank
-- FROM Customers;

-- SELECT *, ROW_NUMBER() OVER(ORDER BY age) AS row_num 
-- FROM Customers;
-- SELECT *, RANK() OVER(ORDER BY age) AS rank 
-- FROM Customers;
-- SELECT *, DENSE_RANK() OVER(ORDER BY age) AS dense_rank
-- FROM Customers;

-- SELECT * FROM Customers ORDER BY age LIMIT 1
-- OFFSET 1;

-- SELECT * FROM Customers ORDER BY age DESC LIMIT 1
--  OFFSET 1;

-- SELECT * FROM Customers WHERE last_name IN
-- (SELECT last_name FROM Customers GROUP BY
-- last_name HAVING COUNT(*) > 1)

-- SELECT * FROM Customers WHERE first_name IN
-- (SELECT first_name FROM Customers GROUP BY first_name
-- HAVING COUNT(*) > 1)

-- SELECT * FROM Customers WHERE age > (
--     SELECT AVG(age) FROM Customers
-- )

-- SELECT * FROM Customers ORDER BY age LIMIT 1;

-- SELECT * FROM Customers ORDER BY age DESC LIMIT 1;

-- SELECT customer_id, first_name, last_name,
-- age, IFNULL(country, 'Unknown') FROM Customers;

-- SELECT * FROM Customers WHERE country IS NULL;

-- SELECT first_name AS Name FROM Customers;

-- SELECT country FROM Customers 
-- GROUP BY country HAVING COUNT(*) > 1;

-- SELECT country, MAX(age) AS maximumAge 
-- FROM Customers GROUP BY country; 

-- SELECT country, AVG(age) AS averageAge 
-- FROM Customers GROUP BY country;

-- SELECT country, COUNT(*) AS numberOfCustomers
-- FROM Customers GROUP BY country;

-- SELECT SUM(age) AS sumOfAges FROM Customers;

-- SELECT AVG(age) as averageAge FROM Customers;

-- SELECT MIN(age) AS minimumAge FROM Customers;

-- SELECT MAX(age) AS maximumAge FROM Customers;

-- SELECT COUNT(*) AS numOfCusFrUSA 
-- FROM Customers WHERE country = 'USA';

-- SELECT COUNT(*) AS totalCount FROM Customers;

-- SELECT * FROM Customers ORDER BY country, age;

-- SELECT * FROM Customers WHERE first_name LIKE '_o%';

-- SELECT * FROM Customers WHERE last_name 
-- LIKE '%son%';

-- SELECT * FROM Customers WHERE last_name LIKE '%e'

-- SELECT * FROM Customers WHERE first_name 
-- LIKE 'J%';

-- SELECT * FROM Customers WHERE
-- age = 22 OR age = 31;

-- SELECT * FROM Customers WHERE age BETWEEN 22 AND 28;

-- SELECT * FROM Customers WHERE customer_id = 4;

-- SELECT * FROM Customers WHERE country != 'USA';

-- SELECT CONCAT(first_name, ' ', last_name) AS Name
-- FROM Customers;

-- SELECT * FROM Customers 
-- WHERE country = 'USA' AND age > 22;

-- SELECT * FROM Customers WHERE country = 'UK';

-- SELECT * FROM Customers WHERE last_name = 'Doe';

-- SELECT * FROM Customers;
-- SELECT first_name, country FROM Customers;

-- SELECT * FROM Customers WHERE country = 'USA';

-- SELECT * FROM Customers WHERE age > 25;

-- SELECT * FROM Customers WHERE age = 22;

-- SELECT DISTINCT country FROM Customers;

-- SELECT * FROM Customers ORDER BY age;

-- SELECT * FROM Customers ORDER BY age DESC;

-- SELECT * FROM Customers WHERE first_name = 'John';