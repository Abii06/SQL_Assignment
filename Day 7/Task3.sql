--Rank products by return count within each category using ROW_NUMBER and return the top three per category.

SELECT * FROM(SELECT C.CategoryName,P.ProductName,COUNT(R.ReturnID) AS ReturnCount,
ROW_NUMBER() OVER(PARTITION BY C.CategoryName ORDER BY COUNT(R.ReturnID) DESC) AS RankNo
FROM Categories C INNER JOIN Products P ON C.CategoryID = P.CategoryID
LEFT JOIN Sales S ON P.ProductID = S.ProductID LEFT JOIN Returns R ON S.SaleID = R.SaleID
GROUP BY C.CategoryName, P.ProductName) AS RankedProducts WHERE RankNo <= 3;