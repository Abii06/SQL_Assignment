--Write usp_Recharge with validation of amount and plan, transactional update of the balance and an insert into the recharge history; return the new balance as an OUTPUT parameter and a status in the return value.

CREATE PROCEDURE usp_Recharge @SubscriberID INT,@PlanID INT,@Amount DECIMAL(10,2),@NewBalance DECIMAL(10,2) OUTPUT
AS
BEGIN
IF @Amount<=0 RETURN 1;
IF NOT EXISTS(SELECT 1 FROM Plans WHERE PlanID=@PlanID) RETURN 2;
IF NOT EXISTS(SELECT 1 FROM Subscribers WHERE SubscriberID=@SubscriberID) RETURN 3;
IF EXISTS(SELECT 1 FROM Subscribers WHERE SubscriberID=@SubscriberID AND SubscriberType='POSTPAID') RETURN 4;
BEGIN TRY
BEGIN TRANSACTION;
UPDATE Subscribers SET Balance=Balance+@Amount,PlanID=@PlanID,ValidityEndDate=DATEADD(DAY,30,GETDATE()) WHERE SubscriberID=@SubscriberID;
SELECT @NewBalance=Balance FROM Subscribers WHERE SubscriberID=@SubscriberID;
INSERT INTO RechargeHistory(SubscriberID,PlanID,RechargeAmount) VALUES(@SubscriberID,@PlanID,@Amount);
COMMIT TRANSACTION;
RETURN 0;
END TRY
BEGIN CATCH
IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
THROW;
END CATCH
END;

DECLARE @NewBalance DECIMAL(10,2),@Status INT; 
EXEC @Status=usp_Recharge @SubscriberID=1,@PlanID=2,@Amount=100,@NewBalance=@NewBalance OUTPUT; 
SELECT @Status AS StatusCode,@NewBalance AS NewBalance;

SELECT SubscriberID,SubscriberName,PlanID,Balance,ValidityEndDate FROM Subscribers WHERE SubscriberID=1;

SELECT * FROM RechargeHistory WHERE SubscriberID=1;

--Invalid recharge amount
DECLARE @NewBalance DECIMAL(10,2),@Status INT;
EXEC @Status=usp_Recharge @SubscriberID=1,@PlanID=2,@Amount=0,@NewBalance=@NewBalance OUTPUT; 
SELECT @Status AS StatusCode,@NewBalance AS NewBalance;

--Invalid planID
DECLARE @NewBalance DECIMAL(10,2),@Status INT; 
EXEC @Status=usp_Recharge @SubscriberID=1,@PlanID=99,@Amount=100,@NewBalance=@NewBalance OUTPUT; 
SELECT @Status AS StatusCode,@NewBalance AS NewBalance;

--Test recharge for a POSTPAID subscriber
DECLARE @NewBalance DECIMAL(10,2),@Status INT; 
EXEC @Status=usp_Recharge @SubscriberID=6,@PlanID=2,@Amount=100,@NewBalance=@NewBalance OUTPUT; 
SELECT @Status AS StatusCode,@NewBalance AS NewBalance;

--Test invalid SubscriberID
DECLARE @NewBalance DECIMAL(10,2),@Status INT; 
EXEC @Status=usp_Recharge @SubscriberID=99,@PlanID=2,@Amount=100,@NewBalance=@NewBalance OUTPUT; 
SELECT @Status AS StatusCode,@NewBalance AS NewBalance;