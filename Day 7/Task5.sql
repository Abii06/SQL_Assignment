--Write a recursive CTE for the product-category tree that shows the full category path of each product.

WITH C AS (SELECT CategoryID,CategoryName,ParentCategoryID,CAST(CategoryName AS VARCHAR(500)) AS FullPath 
FROM Categories WHERE ParentCategoryID IS NULL UNION ALL 
SELECT C1.CategoryID,C1.CategoryName,C1.ParentCategoryID,
CAST(C.FullPath+' > '+C1.CategoryName AS VARCHAR(500)) 
FROM Categories C1 JOIN C ON C1.ParentCategoryID=C.CategoryID) 
SELECT P.ProductName,C.FullPath FROM Products P JOIN C ON P.CategoryID=C.CategoryID;

