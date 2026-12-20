--Create a query combining a join with GROUP BY and an aggregate to show revenue per plan and circle.

--Revenue per plan and circle
SELECT P.PlanName,S.Circle,SUM(I.Amount) AS TotalRevenue 
FROM Plans P INNER JOIN Subscribers S 
ON P.PlanID=S.PlanID INNER JOIN Invoices I 
ON S.SubscriberID=I.SubscriberID 
GROUP BY P.PlanName,S.Circle ORDER BY P.PlanName,S.Circle;