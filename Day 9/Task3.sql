--Create fn_ValidityDaysLeft (scalar) and a table-valued function returning a subscriber's last five recharges.

--Scalar function
CREATE FUNCTION fn_ValidityDaysLeft(@SubscriberID INT) RETURNS INT AS BEGIN DECLARE @Days INT;
SELECT @Days=DATEDIFF(DAY,CAST(GETDATE() AS DATE),ValidityEndDate) FROM Subscribers WHERE SubscriberID=@SubscriberID; 
RETURN @Days; 
END;

SELECT SubscriberID,SubscriberName,fn_ValidityDaysLeft(SubscriberID) AS ValidityDaysLeft FROM Subscribers WHERE SubscriberType='PREPAID';

--Table-valued function
CREATE FUNCTION fn_LastFiveRecharges(@SubscriberID INT) RETURNS TABLE AS 
RETURN (SELECT TOP 5 RechargeID,PlanID,RechargeAmount,RechargeDate FROM RechargeHistory 
WHERE SubscriberID=@SubscriberID ORDER BY RechargeDate DESC,RechargeID DESC);

SELECT * FROM fn_LastFiveRecharges(1);