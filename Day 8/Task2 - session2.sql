--Demonstrate a lost update with two sessions and prevent it with an appropriate isolation level or lock hint.

SELECT StockQuantity FROM Inventory WHERE ProductID=1;

--lost update
UPDATE Inventory SET StockQuantity=10 WHERE ProductID=1;

--lock 
UPDATE Inventory SET StockQuantity=StockQuantity-3 WHERE ProductID=2;

--serializable
UPDATE Inventory SET StockQuantity=StockQuantity-7 WHERE ProductID=3;
