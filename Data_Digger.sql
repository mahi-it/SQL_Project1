-- Create the  database.
CREATE DATABASE DATA_DIGGER;

-- use database
USE data_digger;



-- Create the Customers table 
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(50),
    Address VARCHAR(20)
    );

-- Inserting records into the Customers table.
INSERT INTO customers (CustomerID, Name, Email, Address) VALUES
              (1,'Mahi Patel','Mahi@gmail.com','surat'),
              (2,'Krish Patel','Krish@gmail.com','America'),
              (3,'Reema Patel','Reema@gmail.com','Kashmir'),
              (4,'Diya Patel','Diya@gmail.com','Ahemdabad'),
              (5,'Rahi Patel','mno@gmail.com','Uttar Pradesh'),
              (6,'Mahir Patel','Mahir@gmail.com','Mumbai'),
              (7,'Alice','Alice@gmail.com','Baroda');

-- Retrieve and display all customer records.
SELECT * FROM customers;

-- Update the address of the customer whose current address is America.
UPDATE customers
SET Address = 'Rajasthan'
WHERE Address = 'America';

-- Delete the customer record with CustomerID 6.
DELETE FROM customers WHERE CustomerID = 6;

-- Retrieve the customer record whose name is 'Alice'.
SELECT * FROM customers WHERE Name = 'Alice ';



-- Create the Orders table and link CustomerID to the Customers table.
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount INT,
    FOREIGN KEY (CustomerID) REFERENCES customers (CustomerID)
);

-- Insert sample order records into the Orders table.
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
                 (101,1,'2026-12-01',56000),
                 (102,1,'2025-12-01',5000),
                 (103,1,'2024-11-02',55000),
                 (104,1,'2026-02-03',3650),
                 (202,2,'2026-11-02',45000),
                 (303,3,'2026-10-03',36000),
                 (404,4,'2026-09-04',89000),
                 (505,5,'2026-08-05',85000),
                 (707,7,'2026-07-06',78000);

-- Retrieve all orders placed by the customer with CustomerID 1.
SELECT * FROM orders WHERE customerID = 1;

-- Retrieve and display all order records.
SELECT * FROM orders;

-- Update the total amount of the order with OrderID 707.
UPDATE orders
SET TotalAmount = 10000
WHERE orderID = 707;

-- Delete the order with OrderID 707.
DELETE FROM Orders WHERE OrderID = 707;

-- Retrieve orders placed within the last 30 days.
SELECT * FROM orders
WHERE OrderDate >= DATE_SUB(NOW(), INTERVAL 30 DAY);

-- Calculate the highest, lowest, and average order amounts.
SELECT
    MAX(TotalAmount) AS highest_TotalAmount,
    MIN(TotalAmount) AS lowest_TotalAmount,
    AVG(TotalAmount) AS average_TotalAmount
FROM orders;



-- Create the Products table with ProductID as the primary key.
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

-- Insert sample product records into the Products table.
INSERT INTO Products (ProductID, ProductName, Price, Stock)
VALUES
        (201,'Laptop',55000,15),
        (202,'Mobile',35000,30),
        (203,'Keyboard',1500,20),
        (204,'Mouse',700,25),
        (205,'Tablet',25000,10),
        (206,'Headphones',2000,8),
        (207,'airpods',1200,0);

-- Retrieve all products and sort them by price in descending order.
SELECT * FROM Products ORDER BY Price DESC;

-- Update the price of the product with ProductID 201.
UPDATE products
SET Price = 60000
WHERE ProductID = 201;

-- Delete products that are out of stock.
DELETE FROM Products WHERE Stock = 0;

-- Retrieve products with prices between 500 and 2000.
SELECT * FROM products WHERE Price BETWEEN 500 AND 2000;

-- Retrieve the most expensive product using the MAX() function.
SELECT * FROM products
WHERE Price = (SELECT MAX(Price) FROM products);

-- Retrieve the cheapest product using the MIN() function.
SELECT * FROM products
WHERE Price = (SELECT MIN(Price) FROM products);

-- Create OrderDetails Table
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES orders(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES products(ProductID)
);

-- Insert sample order-detail records into the OrderDetails table.
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, SubTotal)
VALUES
        (1,101,201,1,50000),
        (2,101,202,2,30000),
        (3,202,203,2,1600),
        (4,303,204,3,1500),
        (5,404,205,2,4000),
        (6,505,206,1,6500);

-- Retrieve all order details for OrderID 101.
SELECT * FROM OrderDetails WHERE orderID = 101;

-- Calculate the total revenue from all orders using SUM().
SELECT SUM(TotalAmount) AS Total_Revenue FROM orders;

-- Find the top 3 most ordered products based on total quantity ordered.
SELECT ProductID, SUM(Quantity) AS TotalQuantityOrdered
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalQuantityOrdered DESC
LIMIT 3;

-- Count how many order-detail records contain ProductID 204.
SELECT COUNT(*) AS Times_sold
FROM OrderDetails
WHERE ProductID = 204;
