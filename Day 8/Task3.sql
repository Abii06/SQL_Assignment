--Create indexes for the order-by-customer and stock-by-category reports; use the execution plan to confirm that the indexes are used.

--Create index on order-by-customer reports
CREATE INDEX IX_Orders_CustomerID ON Orders(CustomerID);

--Create an index for stock-by-category reports
CREATE INDEX IX_Products_CategoryID ON Products(CategoryID) INCLUDE(ProductID);

SELECT C.CategoryName,P.ProductName,I.StockQuantity 
FROM Categories C JOIN Products P 
ON C.CategoryID=P.CategoryID JOIN Inventory I 
ON P.ProductID=I.ProductID;
