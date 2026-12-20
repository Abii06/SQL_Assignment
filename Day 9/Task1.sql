--Telecom Low-Balance Follow-up
--A telecom operator must notify prepaid subscribers whose balance is below a threshold.
--Create vw_PrepaidSubscribers and vw_RechargeSummary; use a view to hide postpaid users and sensitive columns.

USE TelecomDB; 

SELECT * FROM Subscribers;
SELECT * FROM Plans;

--Add the required columns
ALTER TABLE Subscribers ADD SubscriberType VARCHAR(10) NOT NULL DEFAULT 'PREPAID', 
Balance DECIMAL(10,2) NOT NULL DEFAULT 0,ValidityEndDate DATE NULL;

--Update data 
UPDATE Subscribers SET Balance=35 WHERE SubscriberID=1;
UPDATE Subscribers SET Balance=120 WHERE SubscriberID=2;
UPDATE Subscribers SET Balance=45 WHERE SubscriberID=3;
UPDATE Subscribers SET Balance=75 WHERE SubscriberID=4;
UPDATE Subscribers SET Balance=0 WHERE SubscriberID=5;

UPDATE Subscribers SET SubscriberType='PREPAID' WHERE SubscriberID IN(1,2,3,4);
UPDATE Subscribers SET SubscriberType='POSTPAID' WHERE SubscriberID=5;

UPDATE Subscribers SET ValidityEndDate=DATEADD(DAY,10,GETDATE()) WHERE SubscriberID=1;
UPDATE Subscribers SET ValidityEndDate=DATEADD(DAY,30,GETDATE()) WHERE SubscriberID=2;
UPDATE Subscribers SET ValidityEndDate=DATEADD(DAY,5,GETDATE()) WHERE SubscriberID=3;
UPDATE Subscribers SET ValidityEndDate=DATEADD(DAY,20,GETDATE()) WHERE SubscriberID=4;
UPDATE Subscribers SET ValidityEndDate=NULL WHERE SubscriberID=5;

INSERT INTO Subscribers VALUES('Kavin Raj','9876543215','Chennai',2,'POSTPAID',0,NULL);

--Create the recharge history table
CREATE TABLE RechargeHistory(RechargeID INT IDENTITY(1,1) PRIMARY KEY,
SubscriberID INT NOT NULL FOREIGN KEY REFERENCES Subscribers(SubscriberID),
PlanID INT NOT NULL FOREIGN KEY REFERENCES Plans(PlanID),
RechargeAmount DECIMAL(10,2) NOT NULL CHECK(RechargeAmount>0),
RechargeDate DATETIME DEFAULT GETDATE());

INSERT INTO RechargeHistory(SubscriberID,PlanID,RechargeAmount) 
VALUES(1,1,199),(1,2,399),(2,2,399),(3,3,699),(4,1,199),(5,2,399),(6,2,399);

--Create the Notifications table
CREATE TABLE Notifications(NotificationID INT IDENTITY(1,1) PRIMARY KEY,
SubscriberID INT NOT NULL FOREIGN KEY REFERENCES Subscribers(SubscriberID),
Message VARCHAR(200) NOT NULL,
NotificationDate DATETIME DEFAULT GETDATE(),
IsSent BIT DEFAULT 0);

--Create vw_PrepaidSubscribers
CREATE VIEW vw_PrepaidSubscribers AS 
SELECT S.SubscriberID,S.SubscriberName,S.Circle,P.PlanName,S.Balance,S.ValidityEndDate 
FROM Subscribers S JOIN Plans P ON S.PlanID=P.PlanID WHERE S.SubscriberType='PREPAID';

--Execute vw_PrepaidSubscribers view
SELECT * FROM vw_PrepaidSubscribers;

--Create vw_RechargeSummary
CREATE VIEW vw_RechargeSummary AS 
SELECT R.RechargeID,S.SubscriberName,P.PlanName,R.RechargeAmount,R.RechargeDate 
FROM RechargeHistory R JOIN Subscribers S 
ON R.SubscriberID=S.SubscriberID JOIN Plans P ON R.PlanID=P.PlanID;

--Execute vw_RechargeSummary view
SELECT * FROM vw_RechargeSummary;