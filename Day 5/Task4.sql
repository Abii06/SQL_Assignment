--Insert, update and delete with OUTPUT and use a MERGE to load a daily visit feed idempotently.

SELECT * FROM Patient
--INSERT with OUTPUT
INSERT INTO Patient
(PatientName,PatientAddress,PatientPhone)
OUTPUT inserted.*
VALUES('Arun Kumar','Chennai','9876543210')

--Insert Data 
INSERT INTO Department (DepartmentName) VALUES ('Cardiology')

INSERT INTO Doctor (DoctorName, DepartmentID)
VALUES('Dr. Ravi', 1)

INSERT INTO Patient(PatientName, PatientAddress, PatientPhone)
VALUES('Arun Kumar', 'Chennai', '9876543210')

INSERT INTO Patient(PatientName, PatientAddress, PatientPhone)
VALUES('Anita', 'Chennai', '8967543677')

INSERT INTO Visit(PatientID,DoctorID,VisitDate,Diagnosis,Prescription,Status) 
VALUES(2,1,'2026-11-15','High Blood Pressure','Medicine A','OPEN'),
(3,1,'2026-11-17','Headache','Medicine B','OPEN');

--UPDATE with OUTPUT
UPDATE Patient SET PatientAddress = 'Coimbatore'
OUTPUT deleted.PatientAddress AS OldAddress,
inserted.PatientAddress AS NewAddress
WHERE PatientID = 1

--DELETE with OUTPUT
DELETE FROM Patient OUTPUT deleted.* WHERE PatientID = 1

--MERGE – Load a Daily Visit Feed Idempotently
--Create DailyVisit table
CREATE TABLE DailyVisit(VisitID INT PRIMARY KEY,
PatientID INT NOT NULL,
DoctorID INT NOT NULL,
VisitDate DATE NOT NULL,
Diagnosis VARCHAR(200) NOT NULL,
Prescription VARCHAR(200),
Status VARCHAR(20) DEFAULT 'OPEN');

SELECT * FROM Department
SELECT * FROM Doctor
SELECT * FROM Patient
SELECT * FROM Visit;

--Insert daily visit records
INSERT INTO DailyVisit VALUES
(5,2,1,'2026-11-15','Blood Pressure','Medicine C','OPEN'),
(6,2,1,'2026-11-17','Headache','Medicine D','OPEN'),
(7,2,1,'2026-11-18','Fever','Medicine E','OPEN');

SELECT * FROM DailyVisit;

SET IDENTITY_INSERT Visit ON;

MERGE Visit AS Target
USING DailyVisit AS Source
ON Target.VisitID = Source.VisitID
WHEN MATCHED THEN UPDATE SET
Target.PatientID = Source.PatientID,
Target.DoctorID = Source.DoctorID,
Target.VisitDate = Source.VisitDate,
Target.Diagnosis = Source.Diagnosis,
Target.Prescription = Source.Prescription,
Target.Status = Source.Status
WHEN NOT MATCHED BY TARGET THEN INSERT
(VisitID,PatientID,DoctorID,VisitDate,Diagnosis,Prescription,Status)
VALUES(Source.VisitID,Source.PatientID,Source.DoctorID,
Source.VisitDate,Source.Diagnosis,Source.Prescription,Source.Status);

SELECT * FROM Visit