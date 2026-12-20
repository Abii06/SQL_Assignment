--Compare the output of the same query under SNAPSHOT and READ COMMITTED when a long-running update is open.

--Read using READ COMMITTED
SET TRANSACTION ISOLATION LEVEL READ COMMITTED; 
SELECT StockQuantity FROM Inventory WHERE ProductID=4;

--SNAPSHOT
SET TRANSACTION ISOLATION LEVEL SNAPSHOT; 
BEGIN TRANSACTION; 
SELECT StockQuantity FROM Inventory WHERE ProductID=4;

COMMIT TRANSACTION;

--Updated stock quantity
SELECT StockQuantity FROM Inventory WHERE ProductID=4;