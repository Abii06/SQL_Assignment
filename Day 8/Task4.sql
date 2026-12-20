--Explain PRIMARY KEY and UNIQUE index behaviour and the cost of over-indexing with a 'too many indexes' experiment on writes.

SET IDENTITY_INSERT inventory ON
--Primary constraint
INSERT INTO Inventory(InventoryID,ProductID,StockQuantity) VALUES(1,9,50);

--Unique constraint
INSERT INTO Inventory(ProductID,StockQuantity) VALUES(1,50);

--Create additional indexes
CREATE INDEX IX_Inventory_StockQuantity ON Inventory(StockQuantity);

CREATE INDEX IX_Inventory_ProductStock ON Inventory(ProductID,StockQuantity);

CREATE INDEX IX_Inventory_StockProduct ON Inventory(StockQuantity,ProductID);

SET STATISTICS TIME ON; 
UPDATE Inventory SET StockQuantity=StockQuantity+1 WHERE ProductID=2;

--Remove unnecessary indexes
DROP INDEX IX_Inventory_StockQuantity ON Inventory;
DROP INDEX IX_Inventory_ProductStock ON Inventory;
DROP INDEX IX_Inventory_StockProduct ON Inventory;