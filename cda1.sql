

# 1. How is the shopping distribution according to gender?

SELECT
    gender,
    COUNT(*) AS Total_Transactions
    FROM customer
	GROUP BY gender;

#2.  Which gender did we sell more products to?
SELECT
    Gender,
    SUM(quantity) AS Total_Products_Sold
FROM customer
GROUP BY gender
ORDER BY Total_Products_Sold DESC;

#3.	Which gender generated more revenue?
SELECT
    Gender,
    SUM(Price) AS Total_Revenue
FROM customer
GROUP BY Gender
ORDER BY Total_Revenue DESC;

#4.	Distribution of purchase categories relative to other columns?
SELECT
    Category,gender,
    COUNT(*) AS Total_Transactions,
    SUM(Quantity) AS Total_Products_Sold,
    SUM(Price) AS Total_Revenue
FROM customer
GROUP BY Category, gender
ORDER BY Total_Transactions DESC;


#5.	How is the shopping distribution according to age?

SELECT
    CASE
        WHEN Age < 20 THEN 'Below 20'
        WHEN Age BETWEEN 20 AND 30 THEN '20-30'
        WHEN Age BETWEEN 31 AND 40 THEN '31-40'
        WHEN Age BETWEEN 41 AND 50 THEN '41-50'
        WHEN Age BETWEEN 51 AND 60 THEN '51-60'
        ELSE 'Above 60'
    END AS Age_Group,
    COUNT(*) AS Total_Transactions
    # ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer), 2) AS Percentage
FROM customer
GROUP BY Age_Group
ORDER BY MIN(Age);


#	6.	Which age cat did we sell more products to?

SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age BETWEEN 56 AND 65 THEN '56-65'
        ELSE 'Other'
    END AS Age_Group,
    SUM(quantity) AS Total_Products_Sold
FROM customer
GROUP BY Age_Group
ORDER BY Total_Products_Sold DESC;

#7. Which age cat generated more revenue?
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age BETWEEN 56 AND 65 THEN '56-65'
        ELSE 'Other'
    END AS Age_Group,
    SUM(price) AS Total_Revenue
FROM customer
GROUP BY Age_Group
ORDER BY Total_Revenue DESC;

#8.	Distribution of purchase categories relative to other columns?

SELECT
    Category,gender,
    COUNT(*) AS Total_Transactions,
    SUM(Quantity) AS Total_Products_Sold,
    SUM(Price) AS Total_Revenue
FROM customer
GROUP BY Category, gender
ORDER BY Total_Transactions DESC;

#9.	Does the payment method have a relation with other columns?

SELECT
    `Payment_Method`,
    Gender,
   CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age BETWEEN 56 AND 65 THEN '56-65'
        ELSE 'Other'
    END AS Age_Group,
    Category,
    `Shopping_Mall`,
    COUNT(*) AS Total_Transactions,
    SUM(quantity) AS Total_Products,
    SUM(price) AS Total_Revenue
FROM customer
GROUP BY
    `Payment_Method`,
    Gender,
    Age_Group,
    Category,
    `Shopping_Mall`
ORDER BY `Payment_Method`, Total_Transactions DESC;

# 10.	How is the distribution of the payment method?

SELECT
    `Payment_Method`,
    COUNT(*) AS Total_Transactions
   
FROM customer
GROUP BY `Payment_Method`
ORDER BY Total_Transactions DESC;


select * from customer; 