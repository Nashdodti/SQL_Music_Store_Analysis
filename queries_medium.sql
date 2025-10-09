-- Medium Level SQL Queries for Music Store Analysis
-- These queries demonstrate intermediate SQL skills: Complex JOINs, Subqueries, Aggregations

-- Q1: Let's invite the artists who have written the most rock music in our dataset
SELECT 
    ar.artist_id,
    ar.name,
    COUNT(t.track_id) AS number_of_songs
FROM artist ar
JOIN album al ON ar.artist_id = al.artist_id
JOIN track t ON al.album_id = t.album_id
JOIN genre g ON t.genre_id = g.genre_id
WHERE g.name = 'Rock'
GROUP BY ar.artist_id, ar.name
ORDER BY number_of_songs DESC
LIMIT 10;

-- Q2: Return all the track names that have a song length longer than the average song length
-- Ordered by song length with the longest songs listed first
SELECT 
    name,
    milliseconds
FROM track
WHERE milliseconds > (
    SELECT AVG(milliseconds) AS avg_track_length
    FROM track
)
ORDER BY milliseconds DESC;

-- Q3: Find the most popular music genre for each country
-- Popularity is determined by the highest purchase amount
WITH popular_genre AS (
    SELECT 
        i.billing_country,
        g.name AS genre_name,
        g.genre_id,
        COUNT(il.quantity) AS purchases,
        ROW_NUMBER() OVER(PARTITION BY i.billing_country ORDER BY COUNT(il.quantity) DESC) AS row_no
    FROM invoice_line il
    JOIN invoice i ON il.invoice_id = i.invoice_id
    JOIN track t ON il.track_id = t.track_id
    JOIN genre g ON t.genre_id = g.genre_id
    GROUP BY i.billing_country, g.name, g.genre_id
)
SELECT 
    billing_country,
    genre_name,
    purchases
FROM popular_genre
WHERE row_no = 1
ORDER BY billing_country;

-- Q4: Write a query that determines the customer that has spent the most on music for each country
WITH customer_country AS (
    SELECT 
        c.customer_id,
        c.first_name,
        c.last_name,
        i.billing_country,
        SUM(i.total) AS total_spending,
        ROW_NUMBER() OVER(PARTITION BY i.billing_country ORDER BY SUM(i.total) DESC) AS row_no
    FROM customer c
    JOIN invoice i ON c.customer_id = i.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name, i.billing_country
)
SELECT 
    billing_country,
    customer_id,
    first_name,
    last_name,
    total_spending
FROM customer_country
WHERE row_no = 1
ORDER BY billing_country;

-- Q5: Find the customer who has spent the most on the artist who has earned the most
WITH best_selling_artist AS (
    SELECT 
        ar.artist_id,
        ar.name AS artist_name,
        SUM(il.unit_price * il.quantity) AS total_sales
    FROM artist ar
    JOIN album al ON ar.artist_id = al.artist_id
    JOIN track t ON al.album_id = t.album_id
    JOIN invoice_line il ON t.track_id = il.track_id
    GROUP BY ar.artist_id, ar.name
    ORDER BY total_sales DESC
    LIMIT 1
)
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    bsa.artist_name,
    SUM(il.unit_price * il.quantity) AS amount_spent
FROM customer c
JOIN invoice i ON c.customer_id = i.customer_id
JOIN invoice_line il ON i.invoice_id = il.invoice_id
JOIN track t ON il.track_id = t.track_id
JOIN album al ON t.album_id = al.album_id
JOIN best_selling_artist bsa ON al.artist_id = bsa.artist_id
GROUP BY c.customer_id, c.first_name, c.last_name, bsa.artist_name
ORDER BY amount_spent DESC;

-- Q6: Find which artists have albums containing multiple genres
SELECT 
    ar.name AS artist_name,
    COUNT(DISTINCT g.genre_id) AS genre_count,
    GROUP_CONCAT(DISTINCT g.name ORDER BY g.name SEPARATOR ', ') AS genres
FROM artist ar
JOIN album al ON ar.artist_id = al.artist_id
JOIN track t ON al.album_id = t.album_id
JOIN genre g ON t.genre_id = g.genre_id
GROUP BY ar.artist_id, ar.name
HAVING genre_count > 1
ORDER BY genre_count DESC;

-- Q7: Calculate the percentage of tracks sold vs total tracks for each genre
SELECT 
    g.name AS genre_name,
    COUNT(DISTINCT t.track_id) AS total_tracks,
    COUNT(DISTINCT il.track_id) AS sold_tracks,
    ROUND((COUNT(DISTINCT il.track_id) * 100.0 / COUNT(DISTINCT t.track_id)), 2) AS sold_percentage
FROM genre g
JOIN track t ON g.genre_id = t.genre_id
LEFT JOIN invoice_line il ON t.track_id = il.track_id
GROUP BY g.genre_id, g.name
ORDER BY sold_percentage DESC;
