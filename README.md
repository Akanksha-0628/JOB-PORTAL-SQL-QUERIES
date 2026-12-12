
# Job Portal Database Management System

## Project Overview
A MySQL-based Job Portal Database Management System designed to manage candidates, recruiters, companies, job postings, and applications.

This project demonstrates practical SQL concepts, from basic database operations to advanced queries.

## Technologies Used
- MySQL 8.0+
- SQL

## Database Tables
1. Users
2. Companies
3. Jobs
4. Applications
5. Skills
6. Candidate_Skills

## Key Features
- Relational database design
- Primary Keys and Foreign Keys
- CRUD Operations
- SQL Joins (INNER, LEFT, RIGHT, SELF, CROSS)
- Aggregate Functions
- GROUP BY and HAVING
- Subqueries and Nested Queries
- Common Table Expressions (CTEs)
- Window Functions
- Indexing and Query Optimization
- Query Execution Analysis using EXPLAIN

## Project Files

| File | Description |
|---|---|
| 01_database_schema.sql | Database and table creation |
| 02_sample_data.sql | Sample data insertion |
| 03_crud_operations.sql | Insert, Update, Delete and Select |
| 04_joins.sql | SQL Joins |
| 05_aggregate_queries.sql | Aggregate Functions |
| 06_subqueries.sql | Subqueries |
| 07_cte_queries.sql | Common Table Expressions |
| 08_window_functions.sql | Window Functions |
| 09_indexes_optimization.sql | Indexing and Optimization |

## How to Run

1. Install MySQL 8.0 or later.
2. Open MySQL Command Line Client.
3. Log in to your MySQL server.
4. Navigate to the folder containing the SQL files using the SOURCE command.
5. Execute the SQL files in the following order:

```sql
SOURCE C:/path/to/01_database_schema.sql;
SOURCE C:/path/to/02_sample_data.sql;
SOURCE C:/path/to/03_crud_operations.sql;
SOURCE C:/path/to/04_joins.sql;
SOURCE C:/path/to/05_aggregate_queries.sql;
SOURCE C:/path/to/06_subqueries.sql;
SOURCE C:/path/to/07_cte_queries.sql;
SOURCE C:/path/to/08_window_functions.sql;
SOURCE C:/path/to/09_indexes_optimization.sql;
```

Replace `C:/path/to/` with your actual folder path.

**Note:** Run the sample data script on a fresh database. The CRUD file modifies and deletes records, so execute it after exploring the other queries if you want to preserve the original sample data.

## Learning Outcomes
- Understanding relational database design.
- Writing basic and advanced SQL queries.
- Managing and retrieving database records.
- Applying joins, subqueries, CTEs and window functions.
- Learning indexing and query optimization concepts.

## Author
**Akanksha Srivastava**

B.Tech in Information Technology
