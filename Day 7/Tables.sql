--Retail Returns and Refunds
--The retailer wants to analyse returns, refunds, products, customers and stores.

--Create the database
CREATE DATABASE RetailDB;

--Use the database
USE RetailDB;

--Create categories table
CREATE TABLE Categories(CategoryID INT IDENTITY(1,1) PRIMARY KEY,
CategoryName VARCHAR(100) NOT NULL UNIQUE,
ParentCategoryID INT NULL FOREIGN KEY REFERENCES Categories(CategoryID));

--Create the Products table
CREATE TABLE Products(ProductID INT IDENTITY(1,1) PRIMARY KEY,
ProductName VARCHAR(100) NOT NULL,
CategoryID INT NOT NULL FOREIGN KEY REFERENCES Categories(CategoryID),
UnitPrice DECIMAL(10,2) NOT NULL CHECK(UnitPrice>=0));

--Create the Customers table
CREATE TABLE Customers(CustomerID INT IDENTITY(1,1) PRIMARY KEY,
CustomerName VARCHAR(100) NOT NULL,
Email VARCHAR(100) UNIQUE,PhoneNumber VARCHAR(15) UNIQUE);

--Create the Stores table
CREATE TABLE Stores(StoreID INT IDENTITY(1,1) PRIMARY KEY,
StoreName VARCHAR(100) NOT NULL,City VARCHAR(100) NOT NULL);

--Create the Employees table
CREATE TABLE Employees(EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
EmployeeName VARCHAR(100) NOT NULL,
ManagerID INT NULL FOREIGN KEY REFERENCES Employees(EmployeeID),
StoreID INT NOT NULL FOREIGN KEY REFERENCES Stores(StoreID));

--Create the Sales table
CREATE TABLE Sales(SaleID INT IDENTITY(1,1) PRIMARY KEY,
ProductID INT NOT NULL FOREIGN KEY REFERENCES Products(ProductID),
CustomerID INT NOT NULL FOREIGN KEY REFERENCES Customers(CustomerID),
StoreID INT NOT NULL FOREIGN KEY REFERENCES Stores(StoreID),
EmployeeID INT NOT NULL FOREIGN KEY REFERENCES Employees(EmployeeID),
SaleDate DATE NOT NULL,Quantity INT NOT NULL CHECK(Quantity>0),
UnitPrice DECIMAL(10,2) NOT NULL CHECK(UnitPrice>=0));

--Create the Returns table
CREATE TABLE Returns(ReturnID INT IDENTITY(1,1) PRIMARY KEY,
SaleID INT NOT NULL FOREIGN KEY REFERENCES Sales(SaleID),ReturnDate DATE NOT NULL,
ReturnQuantity INT NOT NULL CHECK(ReturnQuantity>0),ReturnReason VARCHAR(200));

--Create the Refunds table
CREATE TABLE Refunds(RefundID INT IDENTITY(1,1) PRIMARY KEY,
ReturnID INT NOT NULL FOREIGN KEY REFERENCES Returns(ReturnID),RefundDate DATE NOT NULL,
RefundAmount DECIMAL(10,2) NOT NULL CHECK(RefundAmount>=0));

--Insert sample categories
INSERT INTO Categories(CategoryName,ParentCategoryID) 
VALUES('Electronics',NULL),
('Clothing',NULL),
('Mobiles',1),
('Laptops',1),
('Mens Wear',2),
('Womens Wear',2);

--Insert sample products
INSERT INTO Products(ProductName,CategoryID,UnitPrice) 
VALUES('iPhone 15',3,60000),
('Samsung Galaxy',3,45000),
('Dell Laptop',4,55000),
('HP Laptop',4,50000),
('Mens Shirt',5,1200),
('Mens Jeans',5,1800),
('Womens Dress',6,2500),
('Womens Top',6,1500);

--Insert sample customers
INSERT INTO Customers(CustomerName,Email,PhoneNumber) 
VALUES('Arun Kumar','arun@gmail.com','9876543210'),
('Priya Sharma','priya@gmail.com','9876543211'),
('Rahul Kumar','rahul@gmail.com','9876543212'),
('Sneha Devi','sneha@gmail.com','9876543213'),
('Arun Kumr','arunk@gmail.com','9876543214');

--Insert sample stores
INSERT INTO Stores(StoreName,City) 
VALUES('Chennai Central','Chennai'),
('Coimbatore Mall','Coimbatore'),
('Madurai Plaza','Madurai');

--Insert sample employees
INSERT INTO Employees(EmployeeName,ManagerID,StoreID) 
VALUES('Karthik',NULL,1),
('Divya',1,1),
('Vijay',1,2),
('Anitha',3,2),
('Ramesh',NULL,3);

--Insert sample sales
INSERT INTO Sales(ProductID,CustomerID,StoreID,EmployeeID,SaleDate,Quantity,UnitPrice) 
VALUES(1,1,1,1,'2026-10-01',5,60000),
(1,2,1,2,'2026-10-05',3,60000),
(2,3,2,3,'2026-10-10',4,45000),
(2,4,2,4,'2026-10-15',2,45000),
(3,1,1,1,'2026-11-01',5,55000),
(3,2,2,3,'2026-11-05',3,55000),
(4,3,2,4,'2026-11-08',4,50000),
(4,4,3,5,'2026-11-12',2,50000),
(5,1,1,2,'2026-11-15',10,1200),
(6,2,2,3,'2026-11-16',8,1800),
(7,3,3,5,'2026-11-17',6,2500),
(8,4,3,5,'2026-11-18',4,1500);

--Insert sample returns
INSERT INTO Returns(SaleID,ReturnDate,ReturnQuantity,ReturnReason) 
VALUES(1,'2026-10-10',1,'Damaged product'),
(2,'2026-10-12',1,'Wrong item'),
(3,'2026-10-18',2,'Defective product'),
(5,'2026-11-05',2,'Damaged product'),
(7,'2026-11-10',1,'Quality issue'),
(9,'2026-11-17',2,'Wrong size'),
(10,'2026-11-18',1,'Damaged product'),
(11,'2026-11-18',1,'Defective product');

--Insert sample refunds
INSERT INTO Refunds(ReturnID,RefundDate,RefundAmount) 
VALUES(1,'2026-10-11',60000),
(3,'2026-10-19',45000),
(4,'2026-11-06',22000),
(6,'2026-11-18',1800);