-- Easy Level SQL Queries for Music Store Analysis
-- These queries demonstrate basic SQL skills: SELECT, WHERE, ORDER BY, LIMIT

-- Q1: Who is the senior most employee based on job title?
SELECT 
    employee_id, 
    first_name, 
    last_name, 
    title, 
    levels
FROM employee
ORDER BY levels DESC
LIMIT 1;

-- Q2: Which countries have the most invoices?
SELECT 
    billing_country, 
    COUNT(*) AS invoice_count
FROM invoice
GROUP BY billing_country
ORDER BY invoice_count DESC;

-- Q3: What are top 3 values of total invoice?
SELECT 
    total
FROM invoice
ORDER BY total DESC
LIMIT 3;

-- Q4: Which city has the best customers? Return the city with highest sum of invoice totals
SELECT 
    billing_city,
    SUM(total) AS invoice_total
FROM invoice
GROUP BY billing_city
ORDER BY invoice_total DESC
LIMIT 1;

-- Q5: Who is the best customer? Return the customer who has spent the most money
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(i.total) AS total_spending
FROM customer c
JOIN invoice i ON c.customer_id = i.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spending DESC
LIMIT 1;

-- Q6: Return the email, first name, last name of all Rock Music listeners
SELECT DISTINCT 
    c.email,
    c.first_name,
    c.last_name
FROM customer c
JOIN invoice i ON c.customer_id = i.customer_id
JOIN invoice_line il ON i.invoice_id = il.invoice_id
JOIN track t ON il.track_id = t.track_id
JOIN genre g ON t.genre_id = g.genre_id
WHERE g.name = 'Rock'
ORDER BY c.email;

-- Q7: Return all track names that have a song length longer than the average song length
SELECT 
    name,
    milliseconds
FROM track
WHERE milliseconds > (
    SELECT AVG(milliseconds) 
    FROM track
)
ORDER BY milliseconds DESC;

-- Q8: Find how much amount spent by each customer on artists
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    ar.name AS artist_name,
    SUM(il.unit_price * il.quantity) AS amount_spent
FROM customer c
JOIN invoice i ON c.customer_id = i.customer_id
JOIN invoice_line il ON i.invoice_id = il.invoice_id
JOIN track t ON il.track_id = t.track_id
JOIN album al ON t.album_id = al.album_id
JOIN artist ar ON al.artist_id = ar.artist_id
GROUP BY c.customer_id, c.first_name, c.last_name, ar.name
ORDER BY amount_spent DESC;
