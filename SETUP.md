# 🚀 Project Setup Guide

## 📋 Prerequisites

Before running this project, ensure you have:

- **PostgreSQL** (version 12 or higher)
- **pgAdmin 4** (for database management)
- **Git** (for version control)

## ⚙️ Database Setup Instructions

### Step 1: Create Database
```sql
CREATE DATABASE music_store_analysis;
```

### Step 2: Load the Database
```bash
# Navigate to the project directory
cd SQL_Music_Store_Analysis

# Load the tables and data (the file is a PostgreSQL backup, so it needs pg_restore)
pg_restore -U your_username --no-owner -d music_store_analysis sql/Music_Store_database.sql
```

### Step 3: Run Analysis Queries
```bash
# Execute the analysis queries
psql -U your_username -d music_store_analysis -f sql/Music_Store_Query.sql
```

## 📂 File Structure Overview

```
📦 SQL_Music_Store_Analysis/
├── 📄 README.md                              # Main project documentation
├── 📁 sql/                                   # SQL scripts
│   ├── Music_Store_Query.sql                 # Analysis queries (Easy → Advanced)
│   └── Music_Store_database.sql              # Database creation script
├── 📁 data/                                  # Raw data files
│   ├── album2.csv                            # Sample album data
│   └── music store data.zip                  # Complete dataset
├── 📁 documentation/                         # Project documentation
│   ├── Music Store Analysis-Questions.pdf    # Business requirements
│   ├── MusicDatabaseSchema.png              # Database ERD
│   └── Key_Analysis_Results.md              # Analysis highlights
└── 📁 resources/                            # Additional resources
    └── Raw-Music Store Analysis-SQL Project.zip
```

## 🎯 How to Use This Project

### For Recruiters:
1. **Start with**: `README.md` - Overview and skills demonstration
2. **Review**: `documentation/Key_Analysis_Results.md` - Business insights
3. **Examine**: `sql/Music_Store_Query.sql` - Technical implementation

### For Technical Review:
1. **Database Design**: Check `documentation/MusicDatabaseSchema.png`
2. **Query Complexity**: Review progressive difficulty in SQL files
3. **Business Logic**: Analyze problem-solving approach in queries

### For Hands-on Testing:
1. Follow setup instructions above
2. Execute queries in pgAdmin or psql
3. Modify queries to explore different scenarios

## 🔍 Query Categories Explained

### **Easy Level** (Lines 1-50)
- Basic SELECT statements
- Simple JOINs and aggregations
- Fundamental SQL concepts

### **Moderate Level** (Lines 51-108)
- Multi-table JOINs
- Subqueries and filtering
- Intermediate analytical queries

### **Advanced Level** (Lines 109-231)
- Complex CTEs (Common Table Expressions)
- Window functions and partitioning
- Recursive queries
- Advanced business logic implementation

## 💼 Professional Applications

This project demonstrates readiness for:

- **Data Analyst** positions
- **Business Intelligence** roles  
- **Database Developer** opportunities
- **SQL Developer** positions

## 📞 Questions or Feedback?

Feel free to reach out for:
- Technical discussions about query optimization
- Business case explanations
- Project methodology clarifications
- Career opportunities in data analytics

---

*Developed by Nash Dodti - Demonstrating advanced SQL skills for data-driven business solutions*