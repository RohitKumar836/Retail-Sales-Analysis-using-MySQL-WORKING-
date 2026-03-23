# Retail-Sales-Analysis-using-MySQL-WORKING-
Retail Sales Analysis using MySQL | SQL project analyzing customer behavior, revenue trends, and product performance with real-world dataset
#  Retail Sales Analysis using MySQL

##  Project Overview
This project focuses on analyzing a retail sales dataset using MySQL. The objective is to extract meaningful insights such as customer behavior, revenue trends, and product performance.

---

##  Dataset Description
The dataset contains the following columns:

- Transaction_ID
- Date
- Customer_ID
- Gender
- Age
- Product_Category
- Quantity
- Price_per_Unit
- Total_Amount

---

##  Database Setup

### Step 1: Create Database
CREATE DATABASE RETAIL_SALE;

### Step 2: Use Database
USE RETAIL_SALE;

### Step 3: Create Table
CREATE TABLE sale (
    Transaction_ID INT PRIMARY KEY,
    Date DATE,
    Customer_ID VARCHAR(20),
    Gender VARCHAR(10),
    Age INT,
    Product_Category VARCHAR(100),
    Quantity INT,
    Price_per_Unit DECIMAL(10,2),
    Total_Amount DECIMAL(10,2)
);

---

## Data Import

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/retail_sales_dataset.csv'
INTO TABLE sale
FIELDS TERMINATED BY ','
IGNORE 1 ROWS;

---

##  Challenges Faced & Solutions

### Issue 1:
Error: Incorrect integer value for Customer_ID

Solution:
ALTER TABLE sale MODIFY Customer_ID VARCHAR(20);

---

### Issue 2:
Error: Data too long for Product_Category

Solution:
ALTER TABLE sale MODIFY Product_Category VARCHAR(100);

---

## 📈 Key Analysis & Queries

### 1. Total Transactions
SELECT COUNT(Transaction_ID) AS Total_Transaction FROM sale;

Result: 1000

---

### 2. Unique Customers
SELECT COUNT(DISTINCT Customer_ID) AS Unique_customer_count FROM sale;

Result: 1000

---

### 3. Total Revenue
SELECT SUM(Total_Amount) AS Total_Revenue FROM sale;

Result: 456000.00

---

### 4. Average Transaction Value
SELECT ROUND(SUM(Total_Amount)/COUNT(Transaction_ID),2) AS AVG_Transaction FROM sale;

Result: 456.00

---

### 5. Top 5 Highest Transactions
SELECT Customer_ID, Product_Category, Quantity, Total_Amount
FROM sale
ORDER BY Total_Amount DESC
LIMIT 5;

---

### 6. Highest Revenue Product Category
SELECT Product_Category, SUM(Total_Amount) AS Revenue
FROM sale
GROUP BY Product_Category
ORDER BY Revenue DESC
LIMIT 1;

---

### 7. Gender-wise Revenue Contribution
SELECT Gender, SUM(Total_Amount) AS Revenue
FROM sale
GROUP BY Gender
ORDER BY Revenue DESC;

---

### 8. Average Customer Age
SELECT ROUND(AVG(Age),2) FROM sale;

Result: 41.39

---

### 9. Age Group with Highest Spending
SELECT 
CASE 
    WHEN Age BETWEEN 18 AND 25 THEN '18-25'
    WHEN Age BETWEEN 26 AND 45 THEN '26-45'
    WHEN Age BETWEEN 46 AND 60 THEN '46-60'
    ELSE '60+'
END AS Age_Group,
SUM(Total_Amount) AS Total_spending
FROM sale
GROUP BY Age_Group
ORDER BY Total_spending DESC;

---

### 10. Repeat Customers
SELECT Customer_ID, COUNT(*) AS Purchase_Count
FROM sale
GROUP BY Customer_ID
HAVING COUNT(*) > 1;

---

## Key Insights

- Total Revenue generated: **456,000**
- Average transaction value: **456**
- Highest spending age group: **26–45**
- Female customers contribute slightly higher revenue
- Electronics category generates high-value transactions

---

##  Tools Used

- MySQL
- SQL Queries
- CSV Data Handling

---

##  Conclusion
This project demonstrates SQL skills including data cleaning, aggregation, grouping, and business insight generation.

---

##  Connect With Me
If you like this project, feel free to connect with me on LinkedIn!
