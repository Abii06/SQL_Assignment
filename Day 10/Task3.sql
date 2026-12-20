--Test with a multi-row insert in which one row exceeds capacity and discuss the behaviour.

--Insert sample datas
INSERT INTO Wards(WardID,WardName,Capacity) VALUES(1,'General',2),(2,'ICU',1),(3,'Emergency',3);
INSERT INTO Admissions(AdmissionID,PatientName,WardID) VALUES(101,'Asha',1);

--Exceeding capacity
INSERT INTO Admissions(AdmissionID,PatientName,WardID) VALUES(102,'Bala',1),(103,'Charu',1),(104,'Deepa',2);

SELECT * FROM Admissions;