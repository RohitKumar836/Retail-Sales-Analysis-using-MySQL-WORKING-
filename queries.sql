
--  Project: Retail Sales Analysis using MySQL
--  File: queries.sql
--  Description: SQL queries for data creation, cleaning,
-- and analysis of retail sales dataset



--  DATABASE SETUP

-- Create Database
CREATE DATABASE RETAIL_SALE;

-- Use Database
USE RETAIL_SALE;


--  TABLE CREATION

CREATE TABLE sale (
    Transaction_ID INT PRIMARY KEY,
    Date DATE,
    Customer_ID INT,
    Gender VARCHAR(10),
    Age INT,
    Product_Category VARCHAR(10),
    Quantity INT,
    Price_per_Unit DECIMAL(10,2),
    Total_Amount DECIMAL(10,2)
);


--  DATA IMPORT

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/retail_sales_dataset.csv'
INTO TABLE sale
FIELDS TERMINATED BY ','
IGNORE 1 ROWS;


--  DATA CLEANING & ISSUE RESOLUTION

-- Issue 1: Customer_ID contains string values (e.g., 'CUST001')
-- Solution: Modify column datatype

ALTER TABLE sale
MODIFY Customer_ID VARCHAR(20);


-- Issue 2: Product_Category values exceed defined length
-- Solution: Increase column size

ALTER TABLE sale
MODIFY Product_Category VARCHAR(100);


--  BASIC ANALYSIS QUERIES

-- 1. Total Number of Transactions
SELECT COUNT(Transaction_ID) AS Total_Transactions
FROM sale;


-- 2. Total Unique Customers
SELECT COUNT(DISTINCT Customer_ID) AS Unique_Customers
FROM sale;


-- 3. Total Revenue Generated
SELECT SUM(Total_Amount) AS Total_Revenue
FROM sale;


-- 4. Average Transaction Value
SELECT 
    ROUND(SUM(Total_Amount) / COUNT(Transaction_ID), 2) AS Avg_Transaction_Value
FROM sale;


-- ADVANCED ANALYSIS

-- 5. Top 5 Highest Transactions
SELECT 
    Customer_ID,
    Product_Category,
    Quantity,
    Total_Amount AS Transaction_Value
FROM sale
ORDER BY Transaction_Value DESC
LIMIT 5;


-- 6. Product Category with Highest Revenue
SELECT 
    Product_Category,
    SUM(Total_Amount) AS Total_Revenue
FROM sale
GROUP BY Product_Category
ORDER BY Total_Revenue DESC
LIMIT 1;


-- 7. Revenue Contribution by Gender
SELECT 
    Gender,
    SUM(Total_Amount) AS Total_Revenue
FROM sale
GROUP BY Gender
ORDER BY Total_Revenue DESC;


-- 8. Average Age of Customers
SELECT 
    ROUND(AVG(Age), 2) AS Average_Age
FROM sale;


-- 9. Age Group with Highest Spending
SELECT 
    CASE 
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 45 THEN '26-45'
        WHEN Age BETWEEN 46 AND 60 THEN '46-60'
        ELSE '60+'
    END AS Age_Group,
    SUM(Total_Amount) AS Total_Spending
FROM sale
GROUP BY Age_Group
ORDER BY Total_Spending DESC
LIMIT 1;


-- 10. Repeat Customers (Customers with more than one purchase)
SELECT 
    Customer_ID,
    COUNT(*) AS Purchase_Count
FROM sale
GROUP BY Customer_ID
HAVING COUNT(*) > 1;

--  OPTIONAL: VIEW FULL DATA

SELECT * FROM sale;
