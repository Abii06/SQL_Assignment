--A hospital stores visits in one wide sheet (patient, address, doctor, department, visit date, diagnosis, prescription, bill amount).
--Create the database, tables and constraints; add a default status of 'OPEN' and a check on visit date.

--Create the database
CREATE DATABASE HospitalDB
--Use the database
USE HospitalDB
SELECT DB_NAME() AS CurrentDatabase

--Create table Patient
CREATE TABLE Patient(PatientID INT PRIMARY KEY IDENTITY(1,1) ,
PatientName VARCHAR(100) NOT NULL,
PatientAddress VARCHAR(200) NOT NULL,
PatientPhone VARCHAR(15) UNIQUE NOT NULL)

--Create table Department
CREATE TABLE Department(DepartmentID INT PRIMARY KEY IDENTITY(1,1),
DepartmentName VARCHAR(100) UNIQUE NOT NULL)

--Create table Doctor
CREATE TABLE Doctor(DoctorID INT PRIMARY KEY IDENTITY(1,1),
DoctorName VARCHAR(100) NOT NULL,
DepartmentID INT NOT NULL,
CONSTRAINT FK_Doctor_Dept FOREIGN KEY (DepartmentID)
REFERENCES Department(DepartmentID))

--Create Visit table
CREATE TABLE Visit(VisitID INT PRIMARY KEY IDENTITY(1,1),
PatientID INT NOT NULL FOREIGN KEY (PatientID)
REFERENCES Patient(PatientID),
DoctorID INT NOT NULL FOREIGN KEY (DoctorID)
REFERENCES Doctor(DoctorID),
VisitDate DATE NOT NULL CHECK (VisitDate <= CAST(GETDATE() AS DATE)),
Diagnosis VARCHAR(200) NOT NULL,
Prescription VARCHAR(200),
Status VARCHAR(20) NOT NULL DEFAULT 'OPEN')

--Create Billing Table
CREATE TABLE Billing(BillingID INT PRIMARY KEY IDENTITY(1,1),
VisitID INT UNIQUE NOT NULL FOREIGN KEY (VisitID)
REFERENCES dbo.Visit(VisitID),
BillAmount DECIMAL(10,2) NOT NULL CHECK (BillAmount >= 0))