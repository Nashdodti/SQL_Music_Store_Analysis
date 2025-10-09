# SQL Music Store Analysis

A comprehensive SQL project demonstrating advanced database querying skills through real-world music store data analysis. This project showcases proficiency in complex SQL operations including JOINs, window functions, CTEs, subqueries, and data analytics.

## 📊 Project Overview

This project analyzes a digital music store database to derive business insights and demonstrate SQL expertise. The analysis covers customer behavior, sales patterns, inventory management, and employee performance metrics.

## 🗄️ Database Schema

The database consists of 11 interconnected tables representing a complete music store ecosystem:

### Core Tables:
- **artist** - Music artists/bands
- **album** - Music albums 
- **track** - Individual songs/tracks
- **genre** - Music genres
- **media_type** - Format types (MP3, AAC, etc.)
- **playlist** - Curated song collections
- **playlist_track** - Many-to-many relationship between playlists and tracks

### Business Tables:
- **customer** - Customer information
- **employee** - Staff and management hierarchy
- **invoice** - Purchase transactions
- **invoice_line** - Individual items in each invoice

### Entity Relationship Diagram:
```
artist (1) ──→ (∞) album (1) ──→ (∞) track (∞) ──→ (∞) playlist
                                        │
                                        │ (∞)
                                        ↓
                                   invoice_line (∞) ──→ (1) invoice (∞) ──→ (1) customer
                                                                                      │
                                                                                      ↓ (1)
                                                                                  employee
```

## 🎯 Skills Demonstrated

This project showcases the following SQL capabilities:

### Basic SQL
- ✅ SELECT statements with filtering (WHERE, HAVING)
- ✅ Sorting and limiting results (ORDER BY, LIMIT)
- ✅ Aggregate functions (COUNT, SUM, AVG, MIN, MAX)
- ✅ GROUP BY for data aggregation
- ✅ DISTINCT for unique values

### Intermediate SQL
- ✅ Multiple table JOINs (INNER, LEFT, RIGHT)
- ✅ Subqueries (correlated and non-correlated)
- ✅ Self-joins for hierarchical data
- ✅ CASE statements for conditional logic
- ✅ String functions and date manipulation
- ✅ GROUP_CONCAT for data concatenation

### Advanced SQL
- ✅ Common Table Expressions (CTEs)
- ✅ Window Functions (ROW_NUMBER, RANK, PARTITION BY)
- ✅ Recursive CTEs for hierarchical queries
- ✅ Running totals and moving averages
- ✅ Cohort analysis
- ✅ Advanced aggregations with OVER clause
- ✅ Cross-selling pattern analysis

## 📁 Project Structure

```
SQL_Music_Store_Analysis/
│
├── README.md                    # Project documentation
├── schema.sql                   # Database schema creation script
├── queries_easy.sql            # Beginner level queries
├── queries_medium.sql          # Intermediate level queries
└── queries_advanced.sql        # Advanced level queries
```

## 🚀 Getting Started

### Prerequisites
- MySQL 8.0 or higher (or compatible database system)
- Basic understanding of SQL and relational databases

### Installation Steps

1. **Clone the repository**
```bash
git clone https://github.com/Nashdodti/SQL_Music_Store_Analysis.git
cd SQL_Music_Store_Analysis
```

2. **Create the database**
```bash
mysql -u your_username -p < schema.sql
```

3. **Run the queries**
```bash
# Run easy queries
mysql -u your_username -p music_store < queries_easy.sql

# Run medium queries
mysql -u your_username -p music_store < queries_medium.sql

# Run advanced queries
mysql -u your_username -p music_store < queries_advanced.sql
```

## 📈 Analysis Questions & Insights

### Easy Level Questions
1. Who is the senior most employee based on job title?
2. Which countries have the most invoices?
3. What are the top 3 values of total invoice?
4. Which city has the best customers?
5. Who is the best customer?
6. Return email, first name, last name of all Rock Music listeners
7. Which tracks are longer than average?
8. How much has each customer spent on each artist?

### Medium Level Questions
1. Which artists have written the most rock music?
2. What tracks are longer than average length?
3. What is the most popular music genre for each country?
4. Which customer has spent the most in each country?
5. Which customer spent most on the best-selling artist?
6. Which artists produce music in multiple genres?
7. What percentage of tracks have been sold per genre?

### Advanced Level Questions
1. What are the top 3 best-selling tracks per genre?
2. Calculate running total of sales for each customer
3. Which customers made purchases in consecutive months?
4. Analyze employee hierarchy and calculate total sales per manager
5. Perform cohort analysis of customer purchase behavior
6. Identify cross-selling opportunities (tracks bought together)
7. Calculate Customer Lifetime Value (CLV) and segment customers

## 🎓 Key Learnings

This project demonstrates:
- **Database Design**: Understanding normalized database structures and relationships
- **Query Optimization**: Using indexes and efficient query patterns
- **Business Analytics**: Translating business questions into SQL queries
- **Data Analysis**: Deriving actionable insights from raw data
- **Advanced SQL**: Mastery of complex SQL features and patterns

## 🔍 Sample Query Examples

### Finding Best Customers by Country
```sql
WITH customer_country AS (
    SELECT 
        c.customer_id,
        c.first_name,
        c.last_name,
        i.billing_country,
        SUM(i.total) AS total_spending,
        ROW_NUMBER() OVER(PARTITION BY i.billing_country 
                          ORDER BY SUM(i.total) DESC) AS row_no
    FROM customer c
    JOIN invoice i ON c.customer_id = i.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name, i.billing_country
)
SELECT billing_country, first_name, last_name, total_spending
FROM customer_country
WHERE row_no = 1;
```

### Cohort Analysis
```sql
WITH first_purchase AS (
    SELECT 
        customer_id,
        MIN(DATE_FORMAT(invoice_date, '%Y-%m')) AS cohort_month
    FROM invoice
    GROUP BY customer_id
)
SELECT 
    fp.cohort_month,
    COUNT(DISTINCT fp.customer_id) AS cohort_size,
    SUM(i.total) AS cohort_revenue
FROM first_purchase fp
JOIN invoice i ON fp.customer_id = i.customer_id
GROUP BY fp.cohort_month
ORDER BY fp.cohort_month;
```

## 💡 Use Cases

This analysis can help music store businesses:
- Identify top-performing products and artists
- Understand customer purchasing patterns
- Optimize inventory based on genre popularity
- Target marketing campaigns by geography
- Improve employee performance tracking
- Develop customer retention strategies
- Create personalized recommendations

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📧 Contact

**Nashdodti**
- GitHub: [@Nashdodti](https://github.com/Nashdodti)

## 📝 License

This project is open source and available for educational purposes.

---

⭐ **Star this repository** if you find it helpful for learning SQL!

## 🏆 Skills Showcase

This project demonstrates my proficiency in:
- SQL query writing and optimization
- Database design and normalization
- Data analysis and business intelligence
- Problem-solving with data
- Technical documentation

Perfect for showcasing SQL skills to potential employers or in a data analyst/engineer portfolio!