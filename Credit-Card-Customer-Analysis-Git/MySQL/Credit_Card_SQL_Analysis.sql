CREATE DATABASE credit_card_analysis;
USE credit_card_analysis;
SHOW DATABASES;
SELECT DATABASE();

SELECT COUNT(*) AS Total_Rows
FROM bankchurners;

SELECT *
FROM bankchurners
LIMIT 10;

DESCRIBE bankchurners;

SELECT
SUM(CLIENTNUM IS NULL) AS Client_ID,
SUM(Attrition_Flag IS NULL) AS Attrition,
SUM(Customer_Age IS NULL) AS Age,
SUM(Gender IS NULL) AS Gender
FROM bankchurners;

SELECT COUNT(*) AS Total_Customers
FROM bankchurners;

SELECT
Attrition_Flag,
COUNT(*) AS Total_Customers
FROM bankchurners
GROUP BY Attrition_Flag;

SELECT
Gender,
COUNT(*) AS Total_Customers
FROM bankchurners
GROUP BY Gender;

SELECT
Card_Category,
COUNT(*) AS Total_Customers
FROM bankchurners
GROUP BY Card_Category
ORDER BY Total_Customers DESC;

SELECT
    Income_Category,
    COUNT(*) AS Total_Customers
FROM bankchurners
GROUP BY Income_Category
ORDER BY Total_Customers DESC;

SELECT
    Education_Level,
    COUNT(*) AS Total_Customers
FROM bankchurners
GROUP BY Education_Level
ORDER BY Total_Customers DESC;

SELECT 
Marital_Status, COUNT(*) AS Total_Customers
FROM
bankchurners
GROUP BY Marital_Status
ORDER BY Total_Customers DESC;

SELECT
ROUND(AVG(Credit_Limit),2) AS Average_Credit_Limit
FROM bankchurners;

SELECT
CLIENTNUM,
Credit_Limit
FROM bankchurners
ORDER BY Credit_Limit DESC
LIMIT 10;

SELECT
Income_Category,
ROUND(AVG(Credit_Limit),2) AS Avg_Credit_Limit
FROM bankchurners
GROUP BY Income_Category
ORDER BY Avg_Credit_Limit DESC;