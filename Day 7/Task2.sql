--Demonstrate the NULL pitfall with NOT IN and fix it with NOT EXISTS; use EXCEPT for the same result and compare.

SELECT ReturnID FROM Returns WHERE ReturnID NOT IN 
(SELECT ReturnID FROM Refunds UNION SELECT CAST(NULL AS INT));

--Not exists
SELECT R.ReturnID FROM Returns R WHERE NOT EXISTS
(SELECT 1 FROM Refunds F WHERE F.ReturnID=R.ReturnID);

--except
SELECT ReturnID FROM Returns EXCEPT SELECT ReturnID FROM Refunds;