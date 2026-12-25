
-- CUSTOMER DEMOGRAPHICS STUDY
-- SQL Analysis
-- Database: customer_demographics
-- Table: customer_data

USE customer_demographics;

-- Query 1: View first 10 customers
SELECT *
FROM customer_data
LIMIT 10;

-- Query 2: Total number of customers
SELECT COUNT(*) AS Total_Customers
FROM customer_data;

-- Query 3: Gender distribution
SELECT
    Gender,
    COUNT(*) AS Total_Customers
FROM customer_data
GROUP BY Gender;

-- Query 4: Average customer age
SELECT AVG(Age) AS Average_Age
FROM customer_data;

-- Query 5: Youngest and oldest customers
SELECT
    MIN(Age) AS Youngest_Age,
    MAX(Age) AS Oldest_Age
FROM customer_data;

-- Query 6: Average annual income
SELECT AVG(`Annual Income (k$)`) AS Average_Annual_Income
FROM customer_data;

-- Query 7: Minimum and maximum annual income
SELECT
    MIN(`Annual Income (k$)`) AS Minimum_Income,
    MAX(`Annual Income (k$)`) AS Maximum_Income
FROM customer_data;

-- Query 8: Average spending score
SELECT AVG(`Spending Score (1-100)`) AS Average_Spending_Score
FROM customer_data;

-- Query 9: Minimum and maximum spending score
SELECT
    MIN(`Spending Score (1-100)`) AS Minimum_Spending_Score,
    MAX(`Spending Score (1-100)`) AS Maximum_Spending_Score
FROM customer_data;

-- Query 10: Customer distribution by age group
SELECT
    CASE
        WHEN Age < 25 THEN 'Young'
        WHEN Age BETWEEN 25 AND 40 THEN 'Adult'
        WHEN Age BETWEEN 41 AND 60 THEN 'Middle Age'
        ELSE 'Senior'
    END AS Age_Group,
    COUNT(*) AS Total_Customers
FROM customer_data
GROUP BY Age_Group
ORDER BY Total_Customers DESC;
