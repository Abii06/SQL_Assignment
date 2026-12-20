--Telecom Usage and Billing
--A telecom operator wants usage and billing summaries from subscribers, plans, call_records and invoices.
--Write eight queries: total call minutes per plan, subscribers exceeding their data limit, month-wise revenue, invoices overdue by more than 15 days, subscribers with no usage, ARPU by circle, plan popularity and the top-10 data consumers.

--Create the database
CREATE DATABASE TelecomDB
USE TelecomDB

--Create Table Plans
CREATE TABLE Plans(PlanID INT PRIMARY KEY IDENTITY(1,1),
PlanName VARCHAR(100) NOT NULL,
DataLimitGB DECIMAL(8,2) CHECK (DataLimitGB >= 0) NOT NULL,
MonthlyCharge DECIMAL(10,2) CHECK (MonthlyCharge >= 0) NOT NULL)

--Create Table Subscribers
CREATE TABLE Subscribers(SubscriberID INT PRIMARY KEY IDENTITY(1,1),
SubscriberName VARCHAR(100) NOT NULL,
PhoneNumber VARCHAR(15) UNIQUE NOT NULL,
Circle VARCHAR(50) NOT NULL,
PlanID INT FOREIGN KEY (PlanID)REFERENCES Plans(PlanID) NOT NULL)

--Create Table Call_Records
CREATE TABLE Call_Records(CallRecordID INT PRIMARY KEY IDENTITY(1,1),
SubscriberID INT NOT NULL FOREIGN KEY (SubscriberID)
REFERENCES Subscribers(SubscriberID),
CallDate DATE NOT NULL,
CallDurationMinutes DECIMAL(8,2) CHECK (CallDurationMinutes >= 0) NOT NULL,
DataUsedGB DECIMAL(8,3) NOT NULL CHECK (DataUsedGB >= 0),
RawCallDetail VARCHAR(500))

--Create Table Invoices
CREATE TABLE Invoices(InvoiceID INT PRIMARY KEY IDENTITY(1,1),
SubscriberID INT NOT NULL FOREIGN KEY (SubscriberID)
REFERENCES Subscribers(SubscriberID),
InvoiceDate DATE NOT NULL,
DueDate DATE NOT NULL,
Amount DECIMAL(10,2) NOT NULL CHECK (Amount >= 0),
PaymentDate DATE NULL,
PaymentStatus VARCHAR(20) NOT NULL  DEFAULT 'UNPAID')

--Insert Values
INSERT INTO Plans(PlanName,DataLimitGB,MonthlyCharge)
VALUES('Basic',2.00,199.00),('Standard',5.00,399.00),('Premium',10.00,699.00)

INSERT INTO Subscribers(SubscriberName, PhoneNumber, Circle, PlanID)
VALUES('Arun Kumar','9876543210','Chennai',1),
('Priya Sharma','9876543211','Coimbatore',2),
('Rahul Kumar','9876543212', 'Chennai',3),
('Priya Sharma','9876543213','Madurai',1),
('Sneha Devi','9876543214','Bangalore',2)

INSERT INTO Call_Records(SubscriberID,CallDate,CallDurationMinutes,DataUsedGB,RawCallDetail)VALUES
(1,'2026-11-02',30,1.50,'Call from +91-044-9876543210'),
(1,'2026-11-10',45,1.20,'Call from +91-044-9876543210'),
(2,'2026-11-05',20,2.00,'Call from +91-0422-9876543211'),
(2,'2026-11-12',35,2.00,'Call from +91-0422-9876543211'),
(3,'2026-11-08',60,7.00,'Call from +91-044-9876543212'),
(3,'2026-11-15',40,5.00,'Call from +91-044-9876543212'),
(4,'2026-11-17',25,1.50,'Call from +91-0452-9876543213')

INSERT INTO Invoices(SubscriberID,InvoiceDate,DueDate,Amount,PaymentDate,PaymentStatus)VALUES
(1,'2026-10-01','2026-10-15',199.00,'2026-10-10','PAID'),
(1,'2026-11-01','2026-11-02',199.00,NULL,'UNPAID'),
(2,'2026-11-01','2026-11-05',399.00,'2026-11-04','PAID'),
(3,'2026-11-01','2026-11-02',699.00,NULL,'UNPAID'),
(4,'2026-10-01','2026-10-15',199.00,'2026-10-12','PAID'),
(5,'2026-11-01','2026-11-10',399.00,NULL,'UNPAID')

select * from Subscribers
select * from Plans
select * from Call_Records

--Total call minutes per plan
SELECT P.PlanName,SUM(CR.CallDurationMinutes) AS TotalCallMinutes 
FROM Plans P INNER JOIN Subscribers S 
ON P.PlanID=S.PlanID INNER JOIN Call_Records CR 
ON S.SubscriberID=CR.SubscriberID GROUP BY P.PlanName;

--Subscribers exceeding their data limit
SELECT S.SubscriberID,S.SubscriberName,P.PlanName,P.DataLimitGB,
SUM(CR.DataUsedGB) AS TotalDataUsedGB 
FROM Subscribers S INNER JOIN Plans P 
ON S.PlanID=P.PlanID INNER JOIN Call_Records CR 
ON S.SubscriberID=CR.SubscriberID 
GROUP BY S.SubscriberID,S.SubscriberName,P.PlanName,P.DataLimitGB 
HAVING SUM(CR.DataUsedGB)>P.DataLimitGB;

--Invoices overdue by more than 15 days
SELECT I.InvoiceID,S.SubscriberName,I.InvoiceDate,I.DueDate,I.Amount,
DATEDIFF(DAY,I.DueDate,GETDATE()) AS OverdueDays 
FROM Invoices I INNER JOIN Subscribers S 
ON I.SubscriberID=S.SubscriberID WHERE I.PaymentStatus='UNPAID' 
AND DATEDIFF(DAY,I.DueDate,GETDATE())>15;

--Subscribers with no usage
SELECT S.SubscriberID,S.SubscriberName,S.PhoneNumber 
FROM Subscribers S LEFT JOIN Call_Records CR 
ON S.SubscriberID=CR.SubscriberID 
WHERE CR.CallRecordID IS NULL;

--Calculate the Average Revenue Per User (ARPU) for each telecom circle.
--ARPU = Total Revenue / Number of Subscribers
SELECT S.Circle,SUM(I.Amount)/COUNT(DISTINCT S.SubscriberID) AS ARPU 
FROM Subscribers S INNER JOIN Invoices I 
ON S.SubscriberID=I.SubscriberID GROUP BY S.Circle; 

--Plan popularity
SELECT P.PlanID,P.PlanName,COUNT(S.SubscriberID) AS TotalSubscribers 
FROM Plans P LEFT JOIN Subscribers S 
ON P.PlanID=S.PlanID GROUP BY P.PlanID,P.PlanName 
ORDER BY TotalSubscribers DESC;

--Top 10 data consumers
SELECT TOP 10 S.SubscriberID,S.SubscriberName,SUM(CR.DataUsedGB) AS TotalDataUsedGB 
FROM Subscribers S INNER JOIN Call_Records CR 
ON S.SubscriberID=CR.SubscriberID 
GROUP BY S.SubscriberID,S.SubscriberName 
ORDER BY TotalDataUsedGB DESC;