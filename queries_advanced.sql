-- Advanced Level SQL Queries for Music Store Analysis
-- These queries demonstrate advanced SQL skills: Window Functions, CTEs, Complex Subqueries, Recursive Queries

-- Q1: Find the top 3 best-selling tracks for each genre
WITH ranked_tracks AS (
    SELECT 
        g.name AS genre_name,
        t.name AS track_name,
        ar.name AS artist_name,
        SUM(il.quantity) AS total_sold,
        RANK() OVER(PARTITION BY g.genre_id ORDER BY SUM(il.quantity) DESC) AS rank_in_genre
    FROM genre g
    JOIN track t ON g.genre_id = t.genre_id
    JOIN invoice_line il ON t.track_id = il.track_id
    JOIN album al ON t.album_id = al.album_id
    JOIN artist ar ON al.artist_id = ar.artist_id
    GROUP BY g.genre_id, g.name, t.track_id, t.name, ar.name
)
SELECT 
    genre_name,
    track_name,
    artist_name,
    total_sold,
    rank_in_genre
FROM ranked_tracks
WHERE rank_in_genre <= 3
ORDER BY genre_name, rank_in_genre;

-- Q2: Calculate the running total of sales for each customer over time
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    i.invoice_date,
    i.total,
    SUM(i.total) OVER(PARTITION BY c.customer_id ORDER BY i.invoice_date) AS running_total,
    AVG(i.total) OVER(PARTITION BY c.customer_id ORDER BY i.invoice_date 
                      ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_avg_3_purchases
FROM customer c
JOIN invoice i ON c.customer_id = i.customer_id
ORDER BY c.customer_id, i.invoice_date;

-- Q3: Find customers who have made purchases in consecutive months
WITH monthly_purchases AS (
    SELECT DISTINCT
        customer_id,
        DATE_FORMAT(invoice_date, '%Y-%m') AS purchase_month,
        DATE_FORMAT(DATE_ADD(invoice_date, INTERVAL -1 MONTH), '%Y-%m') AS prev_month
    FROM invoice
),
consecutive_buyers AS (
    SELECT 
        mp1.customer_id,
        mp1.purchase_month
    FROM monthly_purchases mp1
    WHERE EXISTS (
        SELECT 1 
        FROM monthly_purchases mp2
        WHERE mp1.customer_id = mp2.customer_id
        AND mp1.prev_month = mp2.purchase_month
    )
)
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT cb.purchase_month) AS consecutive_purchase_months
FROM customer c
JOIN consecutive_buyers cb ON c.customer_id = cb.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY consecutive_purchase_months DESC;

-- Q4: Analyze employee hierarchy and calculate total sales under each manager
WITH RECURSIVE employee_hierarchy AS (
    -- Base case: top-level employees (no manager)
    SELECT 
        employee_id,
        first_name,
        last_name,
        title,
        reports_to,
        0 AS level,
        CAST(first_name AS CHAR(1000)) AS hierarchy_path
    FROM employee
    WHERE reports_to IS NULL
    
    UNION ALL
    
    -- Recursive case: employees with managers
    SELECT 
        e.employee_id,
        e.first_name,
        e.last_name,
        e.title,
        e.reports_to,
        eh.level + 1,
        CONCAT(eh.hierarchy_path, ' -> ', e.first_name)
    FROM employee e
    INNER JOIN employee_hierarchy eh ON e.reports_to = eh.employee_id
)
SELECT 
    eh.employee_id,
    eh.first_name,
    eh.last_name,
    eh.title,
    eh.level,
    eh.hierarchy_path,
    COALESCE(SUM(i.total), 0) AS total_sales
FROM employee_hierarchy eh
LEFT JOIN customer c ON eh.employee_id = c.support_rep_id
LEFT JOIN invoice i ON c.customer_id = i.customer_id
GROUP BY eh.employee_id, eh.first_name, eh.last_name, eh.title, eh.level, eh.hierarchy_path
ORDER BY eh.level, total_sales DESC;

-- Q5: Find patterns in customer purchase behavior (cohort analysis)
WITH first_purchase AS (
    SELECT 
        customer_id,
        MIN(DATE_FORMAT(invoice_date, '%Y-%m')) AS cohort_month
    FROM invoice
    GROUP BY customer_id
),
purchase_activity AS (
    SELECT 
        fp.customer_id,
        fp.cohort_month,
        DATE_FORMAT(i.invoice_date, '%Y-%m') AS purchase_month,
        PERIOD_DIFF(
            CAST(DATE_FORMAT(i.invoice_date, '%Y%m') AS UNSIGNED),
            CAST(REPLACE(fp.cohort_month, '-', '') AS UNSIGNED)
        ) AS months_since_first_purchase,
        i.total
    FROM first_purchase fp
    JOIN invoice i ON fp.customer_id = i.customer_id
)
SELECT 
    cohort_month,
    months_since_first_purchase,
    COUNT(DISTINCT customer_id) AS active_customers,
    SUM(total) AS cohort_revenue,
    ROUND(AVG(total), 2) AS avg_purchase_value
FROM purchase_activity
GROUP BY cohort_month, months_since_first_purchase
ORDER BY cohort_month, months_since_first_purchase;

-- Q6: Identify cross-selling opportunities by finding tracks frequently bought together
WITH track_pairs AS (
    SELECT 
        il1.track_id AS track_id_1,
        il2.track_id AS track_id_2,
        COUNT(DISTINCT il1.invoice_id) AS times_bought_together
    FROM invoice_line il1
    JOIN invoice_line il2 ON il1.invoice_id = il2.invoice_id 
        AND il1.track_id < il2.track_id
    GROUP BY il1.track_id, il2.track_id
    HAVING times_bought_together >= 2
)
SELECT 
    t1.name AS track_1,
    ar1.name AS artist_1,
    t2.name AS track_2,
    ar2.name AS artist_2,
    tp.times_bought_together,
    ROUND(tp.times_bought_together * 100.0 / (
        SELECT COUNT(DISTINCT invoice_id) FROM invoice_line
    ), 2) AS co_purchase_rate_percentage
FROM track_pairs tp
JOIN track t1 ON tp.track_id_1 = t1.track_id
JOIN track t2 ON tp.track_id_2 = t2.track_id
JOIN album al1 ON t1.album_id = al1.album_id
JOIN album al2 ON t2.album_id = al2.album_id
JOIN artist ar1 ON al1.artist_id = ar1.artist_id
JOIN artist ar2 ON al2.artist_id = ar2.artist_id
ORDER BY times_bought_together DESC, co_purchase_rate_percentage DESC
LIMIT 20;

-- Q7: Calculate customer lifetime value (CLV) and segment customers
WITH customer_metrics AS (
    SELECT 
        c.customer_id,
        c.first_name,
        c.last_name,
        c.country,
        COUNT(DISTINCT i.invoice_id) AS total_purchases,
        SUM(i.total) AS total_spent,
        AVG(i.total) AS avg_order_value,
        MIN(i.invoice_date) AS first_purchase_date,
        MAX(i.invoice_date) AS last_purchase_date,
        DATEDIFF(MAX(i.invoice_date), MIN(i.invoice_date)) AS customer_lifespan_days
    FROM customer c
    JOIN invoice i ON c.customer_id = i.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name, c.country
),
customer_segments AS (
    SELECT 
        *,
        CASE 
            WHEN total_spent >= (SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY total_spent) FROM customer_metrics) 
                THEN 'High Value'
            WHEN total_spent >= (SELECT PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY total_spent) FROM customer_metrics)
                THEN 'Medium Value'
            ELSE 'Low Value'
        END AS value_segment,
        CASE 
            WHEN total_purchases >= 7 THEN 'Frequent'
            WHEN total_purchases >= 4 THEN 'Regular'
            ELSE 'Occasional'
        END AS frequency_segment
    FROM customer_metrics
)
SELECT 
    customer_id,
    first_name,
    last_name,
    country,
    total_purchases,
    ROUND(total_spent, 2) AS total_spent,
    ROUND(avg_order_value, 2) AS avg_order_value,
    customer_lifespan_days,
    value_segment,
    frequency_segment,
    CONCAT(value_segment, ' - ', frequency_segment) AS customer_segment
FROM customer_segments
ORDER BY total_spent DESC;
