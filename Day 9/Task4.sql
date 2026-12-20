--Use a cursor with @@FETCH_STATUS to insert a notification for every subscriber below 50 units, then do the same with one INSERT ... SELECT and compare the time.

--Cursor
SET STATISTICS TIME ON; 
DECLARE @SubscriberID INT,@Balance DECIMAL(10,2); 
DECLARE LowBalanceCursor CURSOR FOR SELECT SubscriberID,Balance FROM Subscribers WHERE SubscriberType='PREPAID' AND Balance<50; 
OPEN LowBalanceCursor; 
FETCH NEXT FROM LowBalanceCursor INTO @SubscriberID,@Balance; 
WHILE @@FETCH_STATUS=0 
BEGIN 
INSERT INTO Notifications(SubscriberID,Message,IsSent) VALUES(@SubscriberID,'Your balance is low. Current balance: '+CAST(@Balance AS VARCHAR(20)),1); 
FETCH NEXT FROM LowBalanceCursor INTO @SubscriberID,@Balance; 
END; 
CLOSE LowBalanceCursor; 
DEALLOCATE LowBalanceCursor;

SELECT * FROM Notifications;

DELETE FROM Notifications;

SET STATISTICS TIME ON; 
INSERT INTO Notifications(SubscriberID,Message,IsSent) 
SELECT SubscriberID,'Your balance is low. Current balance: '+CAST(Balance AS VARCHAR(20)) ,1
FROM Subscribers WHERE SubscriberType='PREPAID' AND Balance<50;