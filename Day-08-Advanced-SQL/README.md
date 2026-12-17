# Day 08 – Advanced SQL

## 📌 Overview
Day 8 focused on learning Advanced SQL concepts used in data analysis. Advanced SQL helps retrieve, combine, and analyze data from multiple database tables using complex queries.

The main objective was to understand advanced SQL operations and solve practical business problems using SQL queries.

## 🎯 Objectives
- Understand advanced SQL concepts.
- Learn different types of JOIN operations.
- Work with subqueries and CTEs.
- Understand SQL window functions.
- Perform ranking and revenue analysis.
- Write at least 20 advanced SQL queries.

## 📚 Topics Covered

### 1. JOIN
JOIN is used to combine records from two or more tables based on a related column.

- INNER JOIN
- LEFT JOIN

### 2. Subquery
A subquery is a query written inside another SQL query. It helps retrieve data based on the result of another query.

### 3. CTE (Common Table Expression)
A CTE is a temporary named result set that makes complex SQL queries easier to read and understand.

### 4. Window Functions

| Function | Description |
|---|---|
| ROW_NUMBER() | Assigns a unique number to each row. |
| RANK() | Assigns a rank based on values, leaving gaps after ties. |
| DENSE_RANK() | Assigns ranks without gaps after ties. |
| LAG() | Retrieves the previous row's value. |
| LEAD() | Retrieves the next row's value. |

## 💻 Practical Tasks

The following problems were solved using advanced SQL queries:

1. Find the top 3 customers.
2. Find the top 3 products per category.
3. Rank customers based on revenue.
4. Calculate monthly revenue.
5. Find previous month's revenue.
6. Calculate month-over-month growth.
7. Rank employees based on salary.
8. Perform INNER JOIN operations.
9. Perform LEFT JOIN operations.
10. Retrieve records using subqueries.
11. Calculate customer revenue using CTEs.
12. Apply window functions for ranking and analysis.

**Deliverable:** Minimum 20 advanced SQL queries.

## 🛠️ Tools Used
- MySQL
- MySQL Workbench
- SQL
- MySQL 8.0 or later

## 📂 Folder Structure

```text
Day-08-Advanced-SQL/
│
├── README.md
├── Day8_Advanced_SQL.sql
└── Advanced_SQL_Queries.ipynb
```

*Keep only the files you have actually created. Update the filenames if your saved files have different names.*

## 🎓 Learning Outcomes

After completing this task, I learned:

- How to combine data from multiple tables using JOINs.
- How to write and execute subqueries.
- How to simplify complex queries using CTEs.
- How to use window functions for ranking.
- How to calculate monthly revenue and growth.
- How to solve real-world analytical problems using advanced SQL.

## 📝 Conclusion

Advanced SQL is an essential skill for Data Analysts and Data Scientists. It helps perform complex data analysis, combine information from multiple tables, calculate business metrics, and generate meaningful insights. Through this task, I gained practical experience in writing advanced SQL queries and using window functions to solve analytical problems.
