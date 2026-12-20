--Demonstrate the effect of NULL on SUM and AVG and correct with ISNULL / COALESCE.

CREATE TABLE NullDemo(Amount DECIMAL(10,2));

INSERT INTO NullDemo VALUES(100),(200),(NULL);

SELECT SUM(Amount) AS TotalAmount,AVG(Amount) AS AverageAmount,COUNT(Amount) AS NonNullCount,COUNT(*) AS TotalRows FROM NullDemo;

--Isnull
SELECT SUM(ISNULL(Amount,0)) AS TotalAmount,AVG(ISNULL(Amount,0)) AS AverageAmount FROM NullDemo;

--Coalesce
SELECT SUM(COALESCE(Amount,0)) AS TotalAmount,AVG(COALESCE(Amount,0)) AS AverageAmount FROM NullDemo;