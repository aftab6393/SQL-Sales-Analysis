-- Create table
CREATE TABLE sales (
    OrderID INT,
    Date DATE,
    Customer VARCHAR(50),
    Product VARCHAR(50),
    Category VARCHAR(50),
    Amount DECIMAL(10,2)
);

-- Total Sales
SELECT SUM(Amount) AS total_sales FROM sales;

-- Sales by Category
SELECT Category, SUM(Amount) AS category_sales
FROM sales
GROUP BY Category;

-- Monthly Revenue
SELECT DATE_FORMAT(Date, '%Y-%m') AS month, SUM(Amount) AS monthly_revenue
FROM sales
GROUP BY month
ORDER BY month;

-- Top 5 Customers
SELECT Customer, SUM(Amount) AS total_spent
FROM sales
GROUP BY Customer
ORDER BY total_spent DESC
LIMIT 5;

-- Average Order Value
SELECT AVG(Amount) AS avg_order_value FROM sales;
