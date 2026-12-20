--An online retailer must reserve stock when an order is placed and release it if payment fails.
--Write a transaction that decrements stock, inserts the order and the order lines; prove the rollback when stock is insufficient.

USE RetailDB;

--Create Inventory table
CREATE TABLE Inventory(InventoryID INT IDENTITY(1,1) PRIMARY KEY,
ProductID INT NOT NULL UNIQUE FOREIGN KEY REFERENCES Products(ProductID),
StockQuantity INT NOT NULL CHECK(StockQuantity>=0));

--Create orders table
CREATE TABLE Orders(OrderID INT IDENTITY(1,1) PRIMARY KEY,
CustomerID INT NOT NULL FOREIGN KEY REFERENCES Customers(CustomerID),
OrderDate DATETIME DEFAULT GETDATE(),
PaymentStatus VARCHAR(20) DEFAULT 'PENDING' CHECK(PaymentStatus IN('PENDING','PAID','FAILED')));

--Create orderdetails table
CREATE TABLE OrderDetails(OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
OrderID INT NOT NULL FOREIGN KEY REFERENCES Orders(OrderID),
ProductID INT NOT NULL  FOREIGN KEY REFERENCES Products(ProductID),
Quantity INT NOT NULL CHECK(Quantity>0),
UnitPrice DECIMAL(10,2) NOT NULL CHECK(UnitPrice>=0));

--Insert values
INSERT INTO Inventory(ProductID,StockQuantity) 
VALUES(1,20),(2,15),(3,25),(4,18),(5,30),(6,22),(7,12),(8,10);

--Check available stock
SELECT P.ProductID,P.ProductName,I.StockQuantity 
FROM Products P JOIN Inventory I ON P.ProductID=I.ProductID;

--transaction - when stock quantity is sufficient
BEGIN TRY
BEGIN TRANSACTION;
IF (SELECT StockQuantity FROM Inventory WHERE ProductID=1)>=5
BEGIN
UPDATE Inventory SET StockQuantity=StockQuantity-5 WHERE ProductID=1;
INSERT INTO Orders(CustomerID,PaymentStatus) VALUES(1,'PENDING');
INSERT INTO OrderDetails(OrderID,ProductID,Quantity,UnitPrice) VALUES(SCOPE_IDENTITY(),1,5,60000);
COMMIT TRANSACTION;
PRINT 'Order placed and stock reserved successfully';
END
ELSE
BEGIN
ROLLBACK TRANSACTION;
PRINT 'Insufficient stock';
END
END TRY
BEGIN CATCH
IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
PRINT ERROR_MESSAGE();
END CATCH;

SELECT * FROM Inventory;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;

--transaction - when stock quantity is not sufficient
BEGIN TRY 
BEGIN TRANSACTION; 
IF (SELECT StockQuantity FROM Inventory WHERE ProductID=1)>=100 
BEGIN UPDATE Inventory SET StockQuantity=StockQuantity-100 WHERE ProductID=1; 
INSERT INTO Orders(CustomerID,PaymentStatus) VALUES(1,'PENDING'); 
INSERT INTO OrderDetails(OrderID,ProductID,Quantity,UnitPrice) VALUES(SCOPE_IDENTITY(),1,100,60000); 
COMMIT TRANSACTION; 
PRINT 'Order placed and stock reserved successfully'; 
END 
ELSE 
BEGIN 
ROLLBACK TRANSACTION; 
PRINT 'Insufficient stock'; 
END 
END TRY 
BEGIN CATCH 
IF @@TRANCOUNT>0 ROLLBACK; 
PRINT ERROR_MESSAGE(); 
END CATCH;