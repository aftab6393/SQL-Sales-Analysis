# Sales Data Analysis (SQL Project)

## 📌 Overview
This project demonstrates SQL queries to analyze sales data.  
It includes queries for total sales, category-wise performance, monthly revenue trends, and top customers.

## 📂 Files
- **sales_data.csv** → Sample dataset
- **sales_analysis.sql** → SQL queries
- **README.md** → Project documentation

## ⚙️ How to Run
1. Create a new database in MySQL/PostgreSQL/SQLite.
2. Import `sales_data.csv` as a table (`sales`).
3. Run `sales_analysis.sql` to get results.

## 📊 Sample Queries
```sql
-- Total sales
SELECT SUM(Amount) AS total_sales FROM sales;

-- Sales by category
SELECT Category, SUM(Amount) AS category_sales
FROM sales
GROUP BY Category;
