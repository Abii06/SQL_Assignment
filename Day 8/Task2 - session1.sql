--Demonstrate a lost update with two sessions and prevent it with an appropriate isolation level or lock hint.

SELECT StockQuantity FROM Inventory WHERE ProductID=1;

-- lost update
UPDATE Inventory SET StockQuantity=8 WHERE ProductID=1;

SELECT StockQuantity FROM Inventory WHERE ProductID=1;

SELECT * FROM Inventory;

--Lock
BEGIN TRANSACTION; 
SELECT StockQuantity FROM Inventory WITH (UPDLOCK) WHERE ProductID=2;

COMMIT TRANSACTION;

SELECT StockQuantity FROM Inventory WHERE ProductID=2;

--Serializable transaction
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE; 
BEGIN TRANSACTION; 
SELECT StockQuantity FROM Inventory WHERE ProductID=3;

COMMIT TRANSACTION;
SELECT StockQuantity FROM Inventory WHERE ProductID=3;