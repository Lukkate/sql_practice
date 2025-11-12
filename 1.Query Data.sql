-- Retrieve All order Data.
SELECT *
FROM orders

-- Retrieve each cutomer's name, country, and score.
SELECT 
	first_name,
	country,
	score
FROM customers

-- Retrieve customer with a score not equal to 0.
SELECT *
FROM customers
WHERE score !=0

-- Retrieve customer from Germany.
SELECT 
	first_name,
	country
FROM customers
WHERE country = 'Germany'

/* Retrieve All customers and 
	sort the results by the highest score first. */ 
SELECT *
FROM customers
ORDER BY score DESC 

/* Retrieve All customers and 
	sort the results by the country and then by the highest score. */ 
SELECT *
FROM customers
ORDER BY country ASC, 
		 score DESC;

-- Find total score for each contry.
SELECT 
	country, -- category
	-- first_name, --All columns in the SELECT must be either aggregated or included in the GROUP BY 
	SUM(score) AS total_score -- aggregation
FROM customers
GROUP BY country -- first_name -- here

-- Find the total score and total number of customers for each country
SELECT
	country,
	SUM(score) AS total_score, -- Aggregated
	COUNT(first_name) AS total_custome -- Aggregated
FROM customers
GROUP BY country

/* Find the average score for each country
	considering only customers with a score not equal to 0
	and return only those contries with an average score greater than 430 */
SELECT 
	country,
	AVG(score) AS average_score
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 430

-- Return unique list of all countries
SELECT DISTINCT country
FROM customers

-- Retrieve only 3 customers
SELECT TOP 3 *
FROM customers

-- Retrieve only 3 customers with the highest score
SELECT TOP 3 *
FROM customers
ORDER BY score DESC

-- Get the two most recent orders
SELECT TOP 2 *
FROM orders
ORDER BY order_date DESC