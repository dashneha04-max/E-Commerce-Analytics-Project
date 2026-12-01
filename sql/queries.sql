-- E-Commerce Analytics Project

CREATE TABLE Customers (
    Customer_ID INT,
    Customer_Name VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Sales (
    Order_ID INT,
    Customer_ID INT,
    Product_Name VARCHAR(100),
    Quantity INT,
    Price DECIMAL(10,2)
);

-- View Customer Details
SELECT * FROM Customers;

-- View Sales Details
SELECT * FROM Sales;

-- Total Sales
SELECT SUM(Quantity * Price) AS Total_Sales
FROM Sales;

-- Top Selling Products
SELECT Product_Name,
       SUM(Quantity) AS Total_Quantity
FROM Sales
GROUP BY Product_Name;
