--Solve ten questions such as products with a return rate above 10 percent, customers with returns but no refund, stores with the highest refund value and employees and their managers.

--Products with a return rate above 10%
SELECT P.ProductName,SUM(R.ReturnQuantity)*100.0/SUM(S.Quantity) AS ReturnRate 
FROM Products P INNER JOIN Sales S ON P.ProductID=S.ProductID INNER JOIN Returns R 
ON S.SaleID=R.SaleID GROUP BY P.ProductName 
HAVING SUM(R.ReturnQuantity)*100.0/SUM(S.Quantity)>10;

--Customers with returns but no refund
SELECT DISTINCT C.CustomerID,C.CustomerName FROM Customers C INNER JOIN Sales S 
ON C.CustomerID=S.CustomerID INNER JOIN Returns R ON S.SaleID=R.SaleID LEFT JOIN Refunds F 
ON R.ReturnID=F.ReturnID WHERE F.RefundID IS NULL;

--Stores with the highest refund value
SELECT ST.StoreID,ST.StoreName,SUM(F.RefundAmount) AS TotalRefund 
FROM Stores ST INNER JOIN Sales S ON ST.StoreID=S.StoreID INNER JOIN Returns R 
ON S.SaleID=R.SaleID INNER JOIN Refunds F ON R.ReturnID=F.ReturnID 
GROUP BY ST.StoreID,ST.StoreName ORDER BY TotalRefund DESC;

--Employees and their managers
SELECT E.EmployeeName AS Employee,M.EmployeeName AS Manager 
FROM Employees E LEFT JOIN Employees M ON E.ManagerID=M.EmployeeID;

--Products with no returns
SELECT P.ProductID,P.ProductName FROM Products P LEFT JOIN Sales S 
ON P.ProductID=S.ProductID LEFT JOIN Returns R ON S.SaleID=R.SaleID 
WHERE R.ReturnID IS NULL;

--Total returns by customer
SELECT C.CustomerID,C.CustomerName,SUM(R.ReturnQuantity) AS TotalReturned 
FROM Customers C INNER JOIN Sales S ON C.CustomerID=S.CustomerID INNER JOIN Returns R 
ON S.SaleID=R.SaleID GROUP BY C.CustomerID,C.CustomerName ORDER BY TotalReturned DESC;

--Total refund amount by month
SELECT MONTH(RefundDate) AS RefundMonth,YEAR(RefundDate) AS RefundYear,
SUM(RefundAmount) AS TotalRefund FROM Refunds GROUP BY MONTH(RefundDate),YEAR(RefundDate) 
ORDER BY RefundYear,RefundMonth;

--Total sales revenue by store
SELECT ST.StoreName,SUM(S.Quantity*S.UnitPrice) AS TotalSalesRevenue 
FROM Stores ST INNER JOIN Sales S ON ST.StoreID=S.StoreID 
GROUP BY ST.StoreName ORDER BY TotalSalesRevenue DESC;

--Employees with no sales
SELECT E.EmployeeID,E.EmployeeName FROM Employees E 
WHERE NOT EXISTS(SELECT * FROM Sales S WHERE S.EmployeeID=E.EmployeeID);

--Customers whose total refunds exceed the average refund amount
SELECT C.CustomerID,C.CustomerName,SUM(F.RefundAmount) AS TotalRefund 
FROM Customers C INNER JOIN Sales S ON C.CustomerID=S.CustomerID INNER JOIN Returns R 
ON S.SaleID=R.SaleID INNER JOIN Refunds F ON R.ReturnID=F.ReturnID 
GROUP BY C.CustomerID,C.CustomerName 
HAVING SUM(F.RefundAmount)>(SELECT AVG(RefundAmount) FROM Refunds);