-- 1. Display all records
SELECT * FROM ecommerce_sales;

-- 2. Total number of customers
SELECT COUNT(*) FROM ecommerce_sales;

-- 3. Total sales
SELECT SUM(Quantity * Price) AS Total_Sales
FROM ecommerce_sales;

-- 4. Sales by city
SELECT City, SUM(Quantity * Price) AS Sales
FROM ecommerce_sales
GROUP BY City;
