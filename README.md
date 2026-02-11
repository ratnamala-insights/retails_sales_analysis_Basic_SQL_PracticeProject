# Retail Sales SQL Analysis Project

## Project Overview

This project is a **basic SQL practice and analysis project** built using **SQL Server**. The objective is to explore, clean, and analyze retail sales data by solving common **business-driven SQL questions (WSQs)**.

The project covers:

* Database and table creation
* Data cleaning (handling NULL values)
* Data exploration
* Business-oriented SQL analysis queries
* Use of aggregation, grouping, window functions, and CTEs

This project is ideal for beginners who want hands-on experience with **real-world SQL querying**.

---

 **Dataset**: Retail sales data imported from CSV

---

## 🗂️ Database & Table Setup

### Create Database

```sql
CREATE DATABASE Retailanalysis;
USE Retailanalysis;
```

### Create Table

```sql
CREATE TABLE retail_sales (
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(15),
    quantiy INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
);
```

---

## 🧹 Data Cleaning

### Check for NULL Values

```sql
SELECT * FROM retail_sales
WHERE transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR category IS NULL
   OR quantiy IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;
```

### Delete Records with NULL Values

```sql
DELETE FROM retail_sales
WHERE transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR category IS NULL
   OR quantiy IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;
```

---

## Data Exploration Queries

### Total Sales Amount

```sql
SELECT SUM(total_sale) AS total_sales
FROM retail_sales;
```

### Total Number of Records

```sql
SELECT COUNT(*) AS total_records
FROM retail_sales;
```

### Unique Customers

```sql
SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales;
```

### Available Categories

```sql
SELECT DISTINCT category
FROM retail_sales;
```

---

## 📊 Business Analysis Queries

### 1. Sales on a Specific Date (2022-11-05)

```sql
SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';
```

### 2. Clothing Transactions with Quantity ≥ 4 in Nov 2022

```sql
SELECT *
FROM retail_sales
WHERE category = 'Clothing'
  AND quantiy >= 4
  AND YEAR(sale_date) = 2022
  AND MONTH(sale_date) = 11;
```

### 3. Total Sales by Category

```sql
SELECT category,
       SUM(total_sale) AS total_sales,
       COUNT(total_sale) AS total_orders
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC;
```

### 4. Average Age of Customers in Beauty Category

```sql
SELECT category,
       AVG(age) AS avg_age
FROM retail_sales
WHERE category = 'Beauty'
GROUP BY category;
```

### 5. Transactions with Total Sale > 1000

```sql
SELECT *
FROM retail_sales
WHERE total_sale > 1000;
```

### 6. Transactions by Gender and Category

```sql
SELECT gender,
       category,
       COUNT(transactions_id) AS total_transactions
FROM retail_sales
GROUP BY gender, category
ORDER BY total_transactions;
```

---

## Monthly Sales Analysis

### Best Selling Month in Each Year (Average Sales)

```sql
SELECT sale_year, sale_month, Avg_sales
FROM (
    SELECT YEAR(sale_date) AS sale_year,
           MONTH(sale_date) AS sale_month,
           ROUND(AVG(total_sale), 2) AS Avg_sales,
           RANK() OVER (
               PARTITION BY YEAR(sale_date)
               ORDER BY AVG(total_sale) DESC
           ) AS Ranks
    FROM retail_sales
    GROUP BY YEAR(sale_date), MONTH(sale_date)
) t1
WHERE Ranks = 1;
```

---

## Customer Analysis

### Top 5 Customers by Total Sales

```sql
SELECT TOP 5 customer_id,
       SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC;
```

### Unique Customers per Category

```sql
SELECT category,
       COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category;
```

---

## Shift-Based Sales Analysis

### Orders by Time Shift

(Morning < 12, Afternoon 12–17, Evening > 17)

```sql
WITH Hourly_sale AS (
    SELECT *,
           CASE
               WHEN DATEPART(HOUR, sale_time) < 12 THEN 'Morning'
               WHEN DATEPART(HOUR, sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
               ELSE 'Evening'
           END AS shift
    FROM retail_sales
)
SELECT shift,
       COUNT(*) AS total_orders
FROM Hourly_sale
GROUP BY shift;
```

---

## Key Learnings

* Hands-on experience with **GROUP BY, HAVING, and ORDER BY**
* Practical use of **window functions (RANK)**
* Writing **CTEs** for readable and maintainable queries
* Understanding **real business questions** using SQL
* Importance of **data cleaning before analysis**

---

## Conclusion

This project strengthened my understanding of **SQL fundamentals and business analysis concepts**. It demonstrates my ability to clean data, analyze trends, and answer business questions using SQL Server.

---
