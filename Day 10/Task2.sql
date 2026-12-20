--Create an AFTER trigger that records all admission inserts, updates and deletes into AdmissionAudit.

--Create the after trigger
CREATE TRIGGER trg_AdmissionAudit ON Admissions 
AFTER INSERT,UPDATE,DELETE AS 
BEGIN 
SET NOCOUNT ON; 
INSERT INTO AdmissionAudit(AdmissionID,ActionType,OldData,NewData) 
SELECT COALESCE(I.AdmissionID,D.AdmissionID),CASE WHEN D.AdmissionID IS NULL THEN 'INSERT' 
WHEN I.AdmissionID IS NULL THEN 'DELETE' 
ELSE 'UPDATE' 
END,
CASE 
WHEN D.AdmissionID IS NOT NULL THEN (SELECT D.PatientName,D.WardID,D.AdmissionDate FOR JSON PATH,WITHOUT_ARRAY_WRAPPER) 
END,
CASE 
WHEN I.AdmissionID IS NOT NULL THEN (SELECT I.PatientName,I.WardID,I.AdmissionDate FOR JSON PATH,WITHOUT_ARRAY_WRAPPER) 
END FROM inserted I FULL OUTER JOIN deleted D ON I.AdmissionID=D.AdmissionID; 
END;

SELECT * FROM AdmissionAudit;

--Update admission
UPDATE Admissions SET PatientName='Asha Kumar' WHERE AdmissionID=101;

--Delete
DELETE FROM Admissions WHERE AdmissionID=101;

SELECT * FROM AdmissionAudit ORDER BY AuditID;