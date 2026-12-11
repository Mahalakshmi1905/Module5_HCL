
-- MODULE 5: CUSTOMER ORDER TRACKING SYSTEM

-- 1. Create Database if it does not exist
IF DB_ID('CustomerOrderDB') IS NULL
    CREATE DATABASE CustomerOrderDB;
GO

USE CustomerOrderDB;
GO

-- 2. Create Customers Table
IF OBJECT_ID('Customers', 'U') IS NULL
BEGIN
    CREATE TABLE Customers (
        CustomerID INT PRIMARY KEY,
        CustomerName VARCHAR(50),
        City VARCHAR(50)
    );
END
GO

-- 3. Create Orders Table
IF OBJECT_ID('Orders', 'U') IS NULL
BEGIN
    CREATE TABLE Orders (
        OrderID INT PRIMARY KEY,
        CustomerID INT,
        OrderDate DATE,
        Amount DECIMAL(10,2),
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
    );
END
GO

-- 4. Insert Customer Details
IF NOT EXISTS (SELECT 1 FROM Customers)
BEGIN
    INSERT INTO Customers (CustomerID, CustomerName, City)
    VALUES
    (1, 'Arjun', 'Salem'),
    (2, 'Priya', 'Erode'),
    (3, 'Karthik', 'Salem'),
    (4, 'Divya', 'Rasipuram');
END
GO

-- 5. Insert Order Details
IF NOT EXISTS (SELECT 1 FROM Orders)
BEGIN
    INSERT INTO Orders (OrderID, CustomerID, OrderDate, Amount)
    VALUES
    (101, 1, '2026-11-10', 2500.00),
    (102, 1, '2026-11-15', 1200.00),
    (103, 2, '2026-11-18', 4500.00),
    (104, 4, '2026-12-01', 800.00);
END
GO

-- TASK 1: Active Orders (INNER JOIN)
SELECT
    Orders.OrderID,
    Customers.CustomerName,
    Customers.City,
    Orders.Amount
FROM Orders
INNER JOIN Customers
ON Orders.CustomerID = Customers.CustomerID;
GO

-- TASK 2: Inactive Customers (LEFT JOIN)
SELECT
    Customers.CustomerID,
    Customers.CustomerName,
    Customers.City
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
WHERE Orders.OrderID IS NULL;
GO

-- TASK 3: Customer Spending Summary
SELECT
    Customers.CustomerName,
    COUNT(Orders.OrderID) AS TotalOrderCount,
    ISNULL(SUM(Orders.Amount), 0) AS TotalAmountSpent
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
GROUP BY Customers.CustomerID, Customers.CustomerName;
GO
