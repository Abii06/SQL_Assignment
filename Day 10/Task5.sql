--Use sp_executesql with an OUTPUT parameter to return the number of admissions for a dynamically chosen ward table.

SELECT * INTO GeneralWard FROM Admissions WHERE WardID=1;
SELECT * INTO ICUWard FROM Admissions WHERE WardID=2;
SELECT * INTO EmergencyWard FROM Admissions WHERE WardID=3;

--Dynamic SQL with output
DECLARE @TableName SYSNAME='ICUWard',@SQL NVARCHAR(MAX),@Total INT; 
SET @SQL=N'SELECT @Count=COUNT(*) FROM '+QUOTENAME(@TableName); 
EXEC sp_executesql @SQL,N'@Count INT OUTPUT',@Count=@Total OUTPUT; 
SELECT @Total AS TotalAdmissions;
