USE bookstore;

-- Question 1: which books were never ordered?


SELECT 
CONCAT(a.title," by ", a.author) AS "books that were never ordered"
FROM books AS a
LEFT JOIN items_order AS b
ON a.book_id = b.book_id
WHERE b.order_id IS NULL;

-- Question 2: how many copies were sold per book?

SELECT title, COALESCE(SUM(quantity),0) AS total_solds
FROM books AS a
LEFT JOIN items_order AS b
ON a.book_id = b.book_id
GROUP BY a.title, a.book_id
ORDER BY total_solds DESC;

-- Question 3: which customers have never ordered?

SELECT full_name AS never_ordered
FROM customers AS a
LEFT JOIN orders AS b
ON a.customer_id = b.customer_id
WHERE b.order_id IS NULL;

-- Question 4: which customers are TOP 3 by spending?

SELECT a.full_name, SUM(d.price * c.quantity) AS spent
FROM customers AS a
INNER JOIN orders AS b
ON a.customer_id = b.customer_id
INNER JOIN items_order AS c
ON b.order_id = c.order_id
INNER JOIN books AS d
ON c.book_id = d.book_id
GROUP BY a.full_name, a.customer_id
ORDER BY spent DESC
LIMIT 3;

-- Question 5: total revenue per month?

SELECT DATE_FORMAT(a.order_date, "%Y-%m") AS month, SUM(c.price * b.quantity) AS revenue
FROM orders AS a
INNER JOIN items_order AS b
ON a.order_id = b.order_id
INNER JOIN books AS c
ON b.book_id = c.book_id
GROUP BY month
ORDER BY month ASC;

-- Question 6: what is the number of customers per city?

SELECT COALESCE(city, "unknown") AS city, COUNT(full_name) as count_of_customers
FROM customers
GROUP BY city 
ORDER BY count_of_customers DESC;

-- Question 7: which authors sold the most?

SELECT a.author, COALESCE(SUM(b.quantity),0) AS solds
FROM books AS a
LEFT JOIN items_order AS b
ON a.book_id = b.book_id
GROUP BY a.author
ORDER BY solds DESC;

-- Question 8: which books are prices above the average?

SELECT title, price, ROUND(price - (SELECT AVG(price) as average
    FROM books), 2) AS above_average
FROM books
WHERE price > (
    SELECT AVG(price) as average
    FROM books)
ORDER BY price DESC;

-- Question 9: rank customers by total spending

WITH customer_totals AS (
    SELECT a.full_name, a.customer_id, SUM(d.price * c.quantity) AS total_spent
    FROM customers AS a
    INNER JOIN orders AS b
    ON a.customer_id = b.customer_id
    INNER JOIN items_order AS c
    ON b.order_id = c.order_id
    INNER JOIN books AS d
    ON c.book_id = d.book_id
    GROUP BY a.full_name, a.customer_id
)
SELECT full_name, total_spent, RANK() OVER (ORDER BY total_spent DESC) AS spending_rank
FROM customer_totals
ORDER BY spending_rank ASC;