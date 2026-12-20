--Show how the procedure would be called from SSMS and describe how the same call is made from C# with CommandType.StoredProcedure.

DECLARE @NewBalance DECIMAL(10,2),@Status INT;
EXEC @Status=usp_Recharge @SubscriberID=2,@PlanID=1,@Amount=200,@NewBalance=@NewBalance OUTPUT; 
SELECT @Status AS StatusCode,@NewBalance AS NewBalance;