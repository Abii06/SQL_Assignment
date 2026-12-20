--A hospital must stop admissions when a ward is full and keep a history of admission changes.
--Create an INSTEAD OF INSERT trigger that blocks an admission when the ward's occupied beds equal its capacity and raises a meaningful error; otherwise inserts the rows.

--Create the wards table
CREATE TABLE Wards(WardID INT PRIMARY KEY,WardName VARCHAR(100) NOT NULL,Capacity INT NOT NULL CHECK(Capacity>0));

--Create the Admissions table
CREATE TABLE Admissions(AdmissionID INT PRIMARY KEY,PatientName VARCHAR(100) NOT NULL,WardID INT NOT NULL,AdmissionDate DATE DEFAULT GETDATE(),FOREIGN KEY(WardID) REFERENCES Wards(WardID));

--Create the admissionaudit table
CREATE TABLE AdmissionAudit(AuditID INT IDENTITY(1,1) PRIMARY KEY,AdmissionID INT,ActionType VARCHAR(10),OldData NVARCHAR(MAX),NewData NVARCHAR(MAX),ActionDate DATETIME DEFAULT GETDATE());

--Create the instead of insert trigger
CREATE TRIGGER trg_CheckCapacity ON Admissions 
INSTEAD OF INSERT AS 
BEGIN 
SET NOCOUNT ON; 
DECLARE @Locked INT; 
SELECT @Locked=COUNT(*) FROM Wards WITH(UPDLOCK,HOLDLOCK) WHERE WardID IN(SELECT WardID FROM inserted); 
IF EXISTS(SELECT 1 FROM Wards W JOIN(SELECT WardID,COUNT(*) AS Incoming FROM inserted GROUP BY WardID) I 
ON W.WardID=I.WardID WHERE (SELECT COUNT(*) FROM Admissions A WITH(READCOMMITTEDLOCK) WHERE A.WardID=W.WardID)+I.Incoming>W.Capacity) 
BEGIN 
THROW 50001,'Admission rejected: Ward capacity exceeded.',1; 
END; 
INSERT INTO Admissions(AdmissionID,PatientName,WardID,AdmissionDate) 
SELECT AdmissionID,PatientName,WardID,AdmissionDate FROM inserted; 
END;

SELECT W.WardID,W.WardName,W.Capacity,COUNT(A.AdmissionID) AS OccupiedBeds,W.Capacity-COUNT(A.AdmissionID) AS AvailableBeds FROM Wards W LEFT JOIN Admissions A ON W.WardID=A.WardID GROUP BY W.WardID,W.WardName,W.Capacity;

INSERT INTO Admissions(AdmissionID,PatientName,WardID) VALUES(109,'Kumar',2);
INSERT INTO Admissions(AdmissionID,PatientName,WardID) VALUES(101,'Raja',2);