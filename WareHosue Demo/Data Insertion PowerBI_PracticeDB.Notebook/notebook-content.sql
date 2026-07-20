-- Fabric notebook source

-- METADATA ********************

-- META {
-- META   "kernel_info": {
-- META     "name": "sqldatawarehouse"
-- META   },
-- META   "dependencies": {
-- META     "warehouse": {
-- META       "default_warehouse": "2c401b38-5f72-94ee-479d-8d07806cca65",
-- META       "known_warehouses": [
-- META         {
-- META           "id": "2c401b38-5f72-94ee-479d-8d07806cca65",
-- META           "type": "Datawarehouse"
-- META         }
-- META       ]
-- META     }
-- META   }
-- META }

-- CELL ********************

-- Create Customers Table
CREATE TABLE Customers (
    CustomerID INT NOT NULL,
    CustomerName VARCHAR(100),
    Gender VARCHAR(10),
    City VARCHAR(50),
    StateName VARCHAR(50),
    Region VARCHAR(20),
    JoinDate DATE
);

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- Create Salespersons Table
CREATE TABLE Salespersons (
    SalespersonID INT NOT NULL,
    SalespersonName VARCHAR(100),
    Region VARCHAR(20),
    HireDate DATE
);

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- Create Products Table
CREATE TABLE Products (
    ProductID INT NOT NULL,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    SubCategory VARCHAR(50),
    UnitPrice DECIMAL(10,2)
);

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- Create Orders Table
CREATE TABLE Orders (
    OrderID INT NOT NULL,
    OrderDate DATE,
    CustomerID INT,
    SalespersonID INT,
    OrderStatus VARCHAR(20),
    PaymentMode VARCHAR(20)
);

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- Create OrderItem Table
CREATE TABLE OrderItems (
    OrderItemID INT NOT NULL,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    DiscountPercent DECIMAL(5,2)
);

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- -- Create Returns Table
CREATE TABLE Returns (
    ReturnID INT NOT NULL,
    OrderItemID INT,
    ReturnDate DATE,
    ReturnReason VARCHAR(100),
    ReturnedAmount DECIMAL(10,2)
);

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- Insertion Records In The Customers 
INSERT INTO Customers VALUES
(1, 'Amit Shah', 'Male', 'Ahmedabad', 'Gujarat', 'West', '2023-01-15'),
(2, 'Priya Patel', 'Female', 'Surat', 'Gujarat', 'West', '2023-03-10'),
(3, 'Rohan Mehta', 'Male', 'Mumbai', 'Maharashtra', 'West', '2023-02-20'),
(4, 'Sneha Iyer', 'Female', 'Pune', 'Maharashtra', 'West', '2023-04-18'),
(5, 'Arjun Nair', 'Male', 'Bengaluru', 'Karnataka', 'South', '2023-05-01'),
(6, 'Kavya Reddy', 'Female', 'Hyderabad', 'Telangana', 'South', '2023-06-12'),
(7, 'Rahul Verma', 'Male', 'Delhi', 'Delhi', 'North', '2023-07-08'),
(8, 'Neha Singh', 'Female', 'Lucknow', 'Uttar Pradesh', 'North', '2023-07-21'),
(9, 'Vikas Yadav', 'Male', 'Jaipur', 'Rajasthan', 'North', '2023-08-17'),
(10, 'Pooja Sharma', 'Female', 'Chandigarh', 'Punjab', 'North', '2023-09-05');

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- Insertion Records In The Salespersons 
INSERT INTO Salespersons VALUES
(101, 'Anil Kumar', 'West', '2022-01-10'),
(102, 'Meera Joshi', 'South', '2022-05-15'),
(103, 'Sanjay Rao', 'North', '2021-11-20'),
(104, 'Divya Menon', 'West', '2023-02-01');

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- -- Insertion Records In The Products 
INSERT INTO Products VALUES
(1001, 'Laptop Pro 14', 'Electronics', 'Laptop', 75000),
(1002, 'Laptop Air 13', 'Electronics', 'Laptop', 62000),
(1003, 'Smartphone X', 'Electronics', 'Mobile', 45000),
(1004, 'Smartphone Lite', 'Electronics', 'Mobile', 22000),
(1005, 'Wireless Mouse', 'Electronics', 'Accessories', 1200),
(1006, 'Office Chair', 'Furniture', 'Chair', 8500),
(1007, 'Study Table', 'Furniture', 'Table', 12000),
(1008, 'Water Bottle', 'Home', 'Kitchen', 600),
(1009, 'Mixer Grinder', 'Home', 'Appliance', 3500),
(1010, 'Notebook Pack', 'Stationery', 'Notebook', 450);

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- -- Insertion Records In The Orders 
INSERT INTO Orders VALUES
(5001, '2024-01-05', 1, 101, 'Completed', 'UPI'),
(5002, '2024-01-09', 2, 101, 'Completed', 'Card'),
(5003, '2024-01-15', 3, 104, 'Completed', 'UPI'),
(5004, '2024-02-02', 4, 104, 'Completed', 'Cash'),
(5005, '2024-02-11', 5, 102, 'Completed', 'Card'),
(5006, '2024-02-19', 6, 102, 'Cancelled', 'UPI'),
(5007, '2024-03-03', 7, 103, 'Completed', 'Card'),
(5008, '2024-03-11', 8, 103, 'Completed', 'UPI'),
(5009, '2024-03-18', 9, 103, 'Completed', 'Cash'),
(5010, '2024-04-01', 10, 103, 'Completed', 'UPI'),
(5011, '2024-04-08', 1, 101, 'Completed', 'Card'),
(5012, '2024-04-12', 2, 101, 'Completed', 'UPI'),
(5013, '2024-04-19', 3, 104, 'Completed', 'Card'),
(5014, '2024-05-03', 4, 104, 'Completed', 'UPI'),
(5015, '2024-05-16', 5, 102, 'Completed', 'Cash'),
(5016, '2024-05-22', 6, 102, 'Completed', 'Card'),
(5017, '2024-06-04', 7, 103, 'Completed', 'UPI'),
(5018, '2024-06-10', 8, 103, 'Completed', 'Card'),
(5019, '2024-06-15', 9, 103, 'Completed', 'UPI'),
(5020, '2024-06-25', 10, 103, 'Completed', 'Cash');

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- -- Insertion Records In The OrdersItems
INSERT INTO OrderItems VALUES
(1, 5001, 1001, 1, 75000, 5),
(2, 5001, 1005, 2, 1200, 0),
(3, 5002, 1003, 1, 45000, 10),
(4, 5002, 1010, 5, 450, 0),
(5, 5003, 1002, 1, 62000, 8),
(6, 5003, 1005, 1, 1200, 0),
(7, 5004, 1006, 2, 8500, 5),
(8, 5004, 1008, 3, 600, 0),
(9, 5005, 1003, 1, 45000, 7),
(10, 5005, 1009, 1, 3500, 0),
(11, 5006, 1004, 1, 22000, 0),
(12, 5007, 1001, 1, 75000, 12),
(13, 5007, 1005, 1, 1200, 0),
(14, 5008, 1004, 2, 22000, 5),
(15, 5008, 1010, 10, 450, 0),
(16, 5009, 1007, 1, 12000, 10),
(17, 5010, 1009, 2, 3500, 0),
(18, 5011, 1003, 1, 45000, 6),
(19, 5011, 1008, 2, 600, 0),
(20, 5012, 1006, 1, 8500, 0),
(21, 5013, 1002, 1, 62000, 5),
(22, 5014, 1001, 1, 75000, 4),
(23, 5014, 1005, 2, 1200, 0),
(24, 5015, 1004, 1, 22000, 3),
(25, 5015, 1008, 4, 600, 0),
(26, 5016, 1007, 1, 12000, 0),
(27, 5017, 1003, 1, 45000, 8),
(28, 5018, 1006, 2, 8500, 5),
(29, 5019, 1009, 3, 3500, 2),
(30, 5020, 1010, 12, 450, 0);

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- -- Insertion Records In The Returns 
INSERT INTO Returns VALUES
(1, 3, '2024-01-20', 'Damaged Product', 40500),
(2, 14, '2024-03-20', 'Wrong Item', 41800),
(3, 21, '2024-04-25', 'Customer Dissatisfied', 58900),
(4, 28, '2024-06-15', 'Damaged Product', 16150);

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 1.	Show all customers from the West region. 
select *  from Customers

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

select CustomerName from Customers where Region='West'

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 2.	Show all completed orders. 
select * from Orders

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

select OrderID from Orders where OrderStatus='Completed'

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 3.	Find all products in the Electronics category. 
select ProductName from Products where Category='Electronics'

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 4.	Count total number of customers by region. 
Select Region , count(CustomerID) as 'no of customer' from Customers group by Region

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

--  5.	Show total number of orders by payment mode.

select PaymentMode, count(OrderID) as 'No of order' from Orders group by PaymentMode

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 6.	Find average product price by category. 

Select Category , AVG(UnitPrice) as 'Avg price' from Products group by Category

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 7.	Show all orders placed in March 2024. 

Select OrderID from Orders where year (OrderDate)=2024 and MONTH(OrderDate)=3

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 8.	Find customers who joined after 2023-06-01. 
select CustomerID,CustomerName from Customers where (JoinDate) > '2023-06-01' 

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


-- 9.	Count number of products in each subcategory. 

select SubCategory , count(ProductID) as 'No of Products'from Products group by SubCategory

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 10.	Show all salespersons and their regions.

select Region , count (SalespersonName) from Salespersons group by Region

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


-- 11.	Find total sales amount for each order


select OrderID , sum(Quantity * UnitPrice) as 'Sum of Orders' from OrderItems
group by OrderID

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 12.	Find total sales by product category. 

Select sum(OI.Quantity * OI.UnitPrice) AS 'TotalSales', P.Category from Products P
join OrderItems OI
ON OI.ProductID=P.ProductID
GROUP BY P.Category
ORDER BY TotalSales desc

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


-- 13.	Find total sales by region. 

select sum(OI.Quantity * OI.UnitPrice) AS 'TotalSales' , C.Region from Customers C
join Orders O
on C.CustomerID=O.CustomerID
JOIN OrderItems OI
On O.OrderID=OI.OrderID
group by C.Region
order by TotalSales desc

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 14.	Find total sales by month. 

select sum(Oi.Quantity * Oi.UnitPrice) AS 'TotalSales' , DateName(Month,O.OrderDate) as 'Month Name'  from Orders O
join OrderItems Oi
on O.OrderID=Oi.OrderID
group by DateName(Month,O.OrderDate)

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 15.	Find total quantity sold by each product

select P.ProductName,Count(OI.ProductID) as 'Total Quantity'  from Products P
join OrderItems OI
on P.ProductID = OI.ProductID
group by P.ProductName
ORDER BY [Total Quantity] DESC

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 16.	Find top 5 products by sales amount. 
select Top 5 P.ProductName, sum(OI.Quantity * OI.UnitPrice) AS 'TotalSales' from Products P
join OrderItems OI
on P.ProductID = OI.ProductID
group by P.ProductName
ORDER BY TotalSales DESC

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 17.	Find total discount amount given by product. 
select Top 5 P.ProductName, sum(DiscountPercent) AS 'TotalDiscount' from Products P
join OrderItems OI
on P.ProductID = OI.ProductID
group by P.ProductName
ORDER BY TotalDiscount DESC

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 18.	Find customer-wise total sales. 

select sum(OI.Quantity * OI.UnitPrice) AS 'TotalSales' , C.CustomerName from Customers C
join Orders O
on C.CustomerID=O.CustomerID
Join OrderItems OI
on O.OrderID=OI.OrderID
GROUP BY CustomerName
ORDER BY TotalSales DESC 

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 19.	Find salesperson-wise total sales.  

SELECT sum(OI.Quantity * OI.UnitPrice) AS 'TotalSales', SP.SalespersonName from Salespersons SP
join Orders O
On SP.SalespersonID=O.SalespersonID
join OrderItems OI
On O.OrderID=OI.OrderID 
GROUP BY SalespersonName
order by TotalSales desc

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 20.	Find state-wise total sales. 
select sum(OI.Quantity * OI.UnitPrice) AS 'TotalSales' , C.StateName from Customers C
join Orders O
on C.CustomerID=O.CustomerID
Join OrderItems OI
on O.OrderID=OI.OrderID
GROUP BY StateName
ORDER BY TotalSales DESC 

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 21.	Find total number of completed vs cancelled orders. 

select OrderStatus,count(OrderID) as 'No of Order' from Orders 
group by OrderStatus 

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 22.	Find average order value. 

WITH OrderSales AS
(
    SELECT 
        O.OrderID,
        SUM((OI.Quantity * OI.UnitPrice) 
            - ((OI.Quantity * OI.UnitPrice) * OI.DiscountPercent / 100.0)) AS OrderValue
    FROM Orders O
    JOIN OrderItems OI
        ON O.OrderID = OI.OrderID
    WHERE O.OrderStatus = 'Completed'
    GROUP BY O.OrderID
)

SELECT AVG(OrderValue) AS AverageOrderValue
FROM OrderSales;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 23.	Find monthly sales trend. 
SELECT 
    YEAR(O.OrderDate) AS Year,
    MONTH(O.OrderDate) AS MonthNumber,
    DATENAME(MONTH, O.OrderDate) AS MonthName,
    SUM(OI.Quantity * OI.UnitPrice) AS TotalSales
FROM Orders O
JOIN OrderItems OI 
    ON O.OrderID = OI.OrderID
GROUP BY 
    YEAR(O.OrderDate),
    MONTH(O.OrderDate),
    DATENAME(MONTH, O.OrderDate)
ORDER BY 
    Year, MonthNumber;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 24.	Find category-wise and subcategory-wise sales. 

Select P.Category , P.SubCategory , SUM(OI.Quantity * OI.UnitPrice) AS 'TotalSales' from Products P
join OrderItems OI 
on P.ProductID = OI.ProductID
group by P.Category , P.SubCategory
ORDER BY TotalSales

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


-- 25.	Which payment mode generated the highest sales? 

select Top 1 O.PaymentMode,SUM(OI.Quantity * OI.UnitPrice) AS 'TotalSales' from  OrderItems OI
join Orders O
on OI.OrderID=O.OrderID 
GROUP BY O.PaymentMode

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 26.	Find the top 3 customers by total sales. 

select Top 3 SUM(OI.Quantity * OI.UnitPrice) AS 'TotalSales',C.CustomerName from Customers C
join Orders O
ON C.CustomerID=O.CustomerID
Join OrderItems OI
on O.OrderID=OI.OrderID
group by C.CustomerName
order by TotalSales desc

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 27.	Find the top 2 products in each category by sales. 
WITH ProductSales AS (
    SELECT 
        P.Category,
        P.ProductName,
        SUM(OI.Quantity * OI.UnitPrice) AS TotalSales,
        ROW_NUMBER() OVER (
            PARTITION BY P.Category 
            ORDER BY SUM(OI.Quantity * OI.UnitPrice) DESC
        ) AS rn
    FROM Products P
    JOIN OrderItems OI
        ON P.ProductID = OI.ProductID
    GROUP BY P.Category, P.ProductName
)

SELECT 
    Category,
    ProductName,
    TotalSales
FROM ProductSales
WHERE rn <= 2;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 28.	Find customers who made more than 1 order. 
SELECT 
    C.CustomerName,
    COUNT(O.OrderID) AS OrderCount
FROM Customers C
JOIN Orders O
    ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerName
HAVING COUNT(O.OrderID) > 1;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 29.	Find products that were never returned. 

SELECT DISTINCT P.ProductName
FROM Products P
LEFT JOIN OrderItems OI
    ON P.ProductID = OI.ProductID
LEFT JOIN Returns R
    ON OI.OrderItemID = R.OrderItemID
WHERE R.OrderItemID IS NULL;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 30.	Find return percentage by product. 


SELECT 
    P.ProductName,
    SUM(OI.Quantity) AS SoldQty,
    COUNT(R.OrderItemID) AS ReturnedQty,
    (COUNT(R.OrderItemID) * 100.0 / SUM(OI.Quantity)) AS ReturnPercentage
FROM Products P
JOIN OrderItems OI
    ON P.ProductID = OI.ProductID
LEFT JOIN Returns R
    ON OI.OrderItemID = R.OrderItemID
GROUP BY P.ProductName;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 31.	Find sales after deducting returned amount. 

SELECT 
    SUM(OI.Quantity * OI.UnitPrice) AS TotalSales,
    SUM(R.ReturnedAmount) AS ReturnedAmount,
    SUM(OI.Quantity * OI.UnitPrice) - SUM(R.ReturnedAmount) AS NetSales
FROM OrderItems OI
LEFT JOIN Returns R
    ON OI.OrderItemID = R.OrderItemID;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 32.	Compare total sales of April vs May. 

SELECT 
    DATENAME(MONTH, O.OrderDate) AS MonthName,
    SUM(OI.Quantity * OI.UnitPrice) AS TotalSales
FROM Orders O
JOIN OrderItems OI
    ON O.OrderID = OI.OrderID
WHERE DATENAME(MONTH, O.OrderDate) IN ('April', 'May')
GROUP BY DATENAME(MONTH, O.OrderDate);

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 33.	Find month-over-month sales growth. 
SELECT 
    DATENAME(MONTH, O.OrderDate) AS MonthName,
    SUM(OI.Quantity * OI.UnitPrice) AS TotalSales
FROM Orders O
JOIN OrderItems OI
    ON O.OrderID = OI.OrderID
GROUP BY DATENAME(MONTH, O.OrderDate);

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 34.	Find each region’s best-selling category. 
WITH SalesData AS (
select C.Region,P.Category,SUM(OI.Quantity * OI.UnitPrice) AS 'TotalSales' 
from Customers C
Join Orders O
on C.CustomerID=O.CustomerID
Join OrderItems OI
ON O.OrderID=OI.OrderID
Join Products P
on OI.ProductID=P.ProductID
Group By C.Region, P.Category
) SELECT 
    Region,
    Category,
    TotalSales
FROM (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY Region
               ORDER BY TotalSales DESC
           ) AS rn
    FROM SalesData
) AS Ranked
WHERE rn = 1;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 35.	Find the salesperson with the highest sales in each region. 
WITH SalesData AS (
    SELECT 
        SP.SalespersonName,
        SP.Region,
        SUM(OI.Quantity * OI.UnitPrice) AS TotalSales
    FROM OrderItems OI
    JOIN Orders O
        ON OI.OrderID = O.OrderID
    JOIN Salespersons SP
        ON O.SalespersonID = SP.SalespersonID
    GROUP BY 
        SP.SalespersonName,
        SP.Region
)
SELECT 
    Region,
    SalespersonName,
    TotalSales
FROM (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY Region
               ORDER BY TotalSales DESC
           ) AS rn
    FROM SalesData
) AS Ranked
WHERE rn = 1;









-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


-- 36.	Find customers who bought both Laptop and Accessories. 

select C.CustomerName from Customers C
join Orders O
On C.CustomerID=O.CustomerID
join OrderItems OI
on O.OrderID=OI.OrderID
join Products P
ON OI.ProductID=P.ProductID
WHERE P.SubCategory IN ('Laptop', 'Accessories')
group by C.CustomerName

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 37.	Find products with sales above category average. 

WITH ProductSales AS (
    SELECT 
        P.ProductName,
        P.Category,
        SUM(OI.Quantity * OI.UnitPrice) AS TotalSales
    FROM Products P
    JOIN OrderItems OI
        ON P.ProductID = OI.ProductID
    GROUP BY P.ProductName, P.Category
)

SELECT *
FROM (
    SELECT *,
           AVG(TotalSales) OVER (PARTITION BY Category) AS CategoryAvg
    FROM ProductSales
) AS T
WHERE TotalSales > CategoryAvg;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 38.	Find order(s) having value greater than average order value. 


SELECT *
FROM (
    SELECT 
        O.OrderID,
        SUM(OI.Quantity * OI.UnitPrice) AS OrderValue,
        AVG(SUM(OI.Quantity * OI.UnitPrice)) OVER () AS AvgOrderValue
    FROM Orders O
    JOIN OrderItems OI
        ON O.OrderID = OI.OrderID
    GROUP BY O.OrderID
) AS T
WHERE OrderValue > AvgOrderValue;



-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 39.customers with same region. 
SELECT C.*
FROM Customers C
JOIN (
    SELECT Region
    FROM Customers
    GROUP BY Region
    HAVING COUNT(*) > 1
) AS T
ON C.Region = T.Region

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 40.	Find the running total of monthly sales.

SELECT 
    YEAR(O.OrderDate) AS Year,
    MONTH(O.OrderDate) AS MonthNumber,
    DATENAME(MONTH, O.OrderDate) AS MonthName,
    SUM(OI.Quantity * OI.UnitPrice) AS MonthlySales,

    SUM(SUM(OI.Quantity * OI.UnitPrice)) OVER (
        PARTITION BY YEAR(O.OrderDate)
        ORDER BY MONTH(O.OrderDate)
    ) AS RunningTotal

FROM Orders O
JOIN OrderItems OI
    ON O.OrderID = OI.OrderID

GROUP BY 
    YEAR(O.OrderDate),
    MONTH(O.OrderDate),
    DATENAME(MONTH, O.OrderDate)

ORDER BY Year, MonthNumber;


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 41.	Rank products by sales amount. 

SELECT 
    P.ProductName,
    SUM(OI.Quantity * OI.UnitPrice) AS TotalSales,
    RANK() OVER (
        ORDER BY SUM(OI.Quantity * OI.UnitPrice) DESC
    ) AS SalesRank
FROM Products P
JOIN OrderItems OI 
    ON OI.ProductID = P.ProductID
GROUP BY P.ProductName
ORDER BY SalesRank;


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 42.	Rank products within each category by sales.

SELECT 
    P.Category,
    P.ProductName,
    SUM(OI.Quantity * OI.UnitPrice) AS TotalSales,
    RANK() OVER (
        PARTITION BY P.Category
        ORDER BY SUM(OI.Quantity * OI.UnitPrice) DESC
    ) AS SalesRank
FROM Products P
JOIN OrderItems OI 
    ON OI.ProductID = P.ProductID
GROUP BY P.Category, P.ProductName
ORDER BY P.Category, SalesRank;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 43.	Use ROW_NUMBER() to show most recent order per customer. 

SELECT *
FROM (
    SELECT 
        CustomerID,
        OrderID,
        OrderDate,
        ROW_NUMBER() OVER (
            PARTITION BY CustomerID 
            ORDER BY OrderDate DESC
        ) AS rn
    FROM Orders
) t
WHERE rn = 1;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 44.	Use LAG() to compare a month’s sales with previous month. 
WITH MonthlySales AS (
    SELECT 
        DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1) AS SalesMonth,
        SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPercent / 100.0)) AS TotalSales
    FROM Orders o
    JOIN OrderItems oi ON o.OrderID = oi.OrderID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1)
)
SELECT 
    SalesMonth,
    TotalSales,
    LAG(TotalSales) OVER (ORDER BY SalesMonth) AS PreviousMonthSales,
    TotalSales - LAG(TotalSales) OVER (ORDER BY SalesMonth) AS Difference
FROM MonthlySales;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 45. Use DENSE_RANK() to rank customers by total sales
SELECT 
    o.CustomerID,
    SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPercent / 100.0)) AS TotalSales,
    DENSE_RANK() OVER (
        ORDER BY SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPercent / 100.0)) DESC
    ) AS SalesRank
FROM Orders o
JOIN OrderItems oi ON o.OrderID = oi.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY o.CustomerID;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 46. Find second highest selling product in each category
WITH ProductSales AS (
    SELECT 
        p.Category,
        p.ProductID,
        p.ProductName,
        SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPercent / 100.0)) AS TotalSales
    FROM OrderItems oi
    JOIN Products p ON oi.ProductID = p.ProductID
    GROUP BY p.Category, p.ProductID, p.ProductName
)
SELECT *
FROM (
    SELECT *,
        DENSE_RANK() OVER (
            PARTITION BY Category
            ORDER BY TotalSales DESC
        ) AS rk
    FROM ProductSales
) t
WHERE rk = 2;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- 47. Show top 1 salesperson per region
WITH SalesData AS (
    SELECT 
        s.Region,
        s.SalespersonID,
        s.SalespersonName,
        SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPercent / 100.0)) AS TotalSales
    FROM Orders o
    JOIN OrderItems oi ON o.OrderID = oi.OrderID
    JOIN Salespersons s ON o.SalespersonID = s.SalespersonID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY s.Region, s.SalespersonID, s.SalespersonName
)
SELECT *
FROM (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY Region
            ORDER BY TotalSales DESC
        ) AS rn
    FROM SalesData
) t
WHERE rn = 1;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

--48. Find month-over-month growth %
WITH MonthlySales AS (
    SELECT 
        DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1) AS SalesMonth,
        SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPercent / 100.0)) AS TotalSales
    FROM Orders o
    JOIN OrderItems oi ON o.OrderID = oi.OrderID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1)
)
SELECT 
    SalesMonth,
    TotalSales,
    LAG(TotalSales) OVER (ORDER BY SalesMonth) AS PreviousMonthSales,
    ROUND(
        (TotalSales - LAG(TotalSales) OVER (ORDER BY SalesMonth)) * 100.0 /
        LAG(TotalSales) OVER (ORDER BY SalesMonth),
        2
    ) AS MoM_Growth_Percent
FROM MonthlySales;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


-- 49. Find cumulative sales month by month
WITH MonthlySales AS (
    SELECT 
        DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1) AS SalesMonth,
        SUM(oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPercent / 100.0)) AS TotalSales
    FROM Orders o
    JOIN OrderItems oi ON o.OrderID = oi.OrderID
    WHERE o.OrderStatus = 'Completed'
    GROUP BY DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1)
)
SELECT 
    SalesMonth,
    TotalSales,
    SUM(TotalSales) OVER (
        ORDER BY SalesMonth
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS CumulativeSales
FROM MonthlySales;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


-- 50. Customer retention (ordered in more than one month)
SELECT 
    CustomerID,
    COUNT(DISTINCT DATEFROMPARTS(YEAR(OrderDate), MONTH(OrderDate), 1)) AS ActiveMonths
FROM Orders
WHERE OrderStatus = 'Completed'
GROUP BY CustomerID
HAVING COUNT(DISTINCT DATEFROMPARTS(YEAR(OrderDate), MONTH(OrderDate), 1)) > 1;

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
