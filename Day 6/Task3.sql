--Use fuzzy string matching to find likely duplicate subscriber names and explain the threshold chosen.

ALTER DATABASE SCOPED CONFIGURATION SET PREVIEW_FEATURES=ON;

select * from Subscribers
--Find likely duplicate subscriber names
SELECT S1.SubscriberID AS ID1,S1.SubscriberName AS Name1,S2.SubscriberID AS ID2,S2.SubscriberName AS Name2,
EDIT_DISTANCE(S1.SubscriberName,S2.SubscriberName) AS EditDistance 
FROM Subscribers S1 INNER JOIN Subscribers S2 
ON S1.SubscriberID<S2.SubscriberID 
WHERE EDIT_DISTANCE(S1.SubscriberName,S2.SubscriberName)<=2;