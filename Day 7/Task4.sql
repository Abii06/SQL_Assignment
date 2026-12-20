--Produce a month-on-month change in refunds with LAG and group totals using GROUPING SETS.

--Calculate month-on-month refund changes
SELECT MONTH(RefundDate) AS RefundMonth,SUM(RefundAmount) AS TotalRefund,
LAG(SUM(RefundAmount)) OVER(ORDER BY YEAR(RefundDate),MONTH(RefundDate)) AS PreviousRefund,
SUM(RefundAmount)-LAG(SUM(RefundAmount)) OVER(ORDER BY YEAR(RefundDate),MONTH(RefundDate)) AS RefundChange
FROM Refunds GROUP BY YEAR(RefundDate),MONTH(RefundDate) ORDER BY YEAR(RefundDate),MONTH(RefundDate);

--group totals 
SELECT ST.StoreName,MONTH(F.RefundDate) AS RefundMonth,SUM(F.RefundAmount) AS TotalRefund 
FROM Stores ST JOIN Sales S ON ST.StoreID=S.StoreID JOIN Returns R 
ON S.SaleID=R.SaleID JOIN Refunds F ON R.ReturnID=F.ReturnID GROUP BY 
GROUPING SETS((ST.StoreName),(MONTH(F.RefundDate)),());