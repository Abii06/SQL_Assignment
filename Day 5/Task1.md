# Task 1 – Hospital Database Normalization (1NF to 3NF)
Design a normalized hospital database by converting a single denormalized hospital visit table into five separate relational tables:

1. Patient
2. Doctor
3. Department
4. Visit
5. Billing

The objective is to eliminate redundant data, avoid insertion, update and deletion anomalies, and maintain data integrity through appropriate keys and constraints.

## Business Scenario

A hospital maintains patient visits in a single wide table containing patient information, doctor details, department information, visit details, diagnosis, prescription and billing amount.

Storing all information in one table creates data redundancy because patient, doctor and department details are repeated whenever a patient visits the hospital.

## Initial Denormalized Table Design

### Table Name: HospitalVisit_Denormalized

The initial table contains the following attributes:

| Column Name | Data Type | Description |
|---|---|---|
| PatientID | VARCHAR(10) | Unique patient identifier |
| PatientName | VARCHAR(100) | Patient's full name |
| PatientAddress | VARCHAR(200) | Patient's address |
| PatientPhone | VARCHAR(15) | Patient's contact number |
| DoctorName | VARCHAR(100) | Doctor's name |
| DepartmentName | VARCHAR(100) | Department name |
| VisitDate | DATE | Date of hospital visit |
| Diagnosis | VARCHAR(200) | Medical diagnosis |
| Prescription | VARCHAR(200) | Prescribed medication |
| BillAmount | DECIMAL(10,2) | Total bill amount |

### Initial Constraints

| Constraint | Column | Purpose |
|---|---|---|
| Unique | PatientPhone | Prevents duplicate patient phone numbers |
| NOT NULL | Required attributes | Ensures mandatory information is provided |
| CHECK | BillAmount | Prevents negative billing amounts |


## Problems with the Denormalized Table

The initial table has the following issues:

- Data Redundancy: Patient and doctor information is repeated across multiple visits.
- Update Anomaly: Updating a patient's address requires changing multiple records.
- Insertion Anomaly: Patient or doctor information cannot be stored independently without a visit record.
- Deletion Anomaly: Deleting a patient's last visit may accidentally remove the only stored patient information.

## Functional Dependencies

A functional dependency describes how one attribute determines another attribute.

The identified dependencies are:

| Determinant | Dependent Attributes |
|---|---|
| PatientID | PatientName, PatientAddress, PatientPhone |
| DoctorName | DepartmentName  |
| PatientID + VisitDate | DoctorName, DepartmentName, Diagnosis, Prescription, BillAmount |

## Normalization Process

### First Normal Form (1NF)

**Rule:** Every column must contain atomic values, and there must be no  multiple values in a single cell.

- Each column stores a single value.
- No column contains multiple phone numbers or prescriptions.
- Each row represents one patient visit.
- Each patient visit is uniquely identified by the composite key.

**Result:** The initial table satisfies 1NF.

### Second Normal Form (2NF)

**Rule:** The table must satisfy 1NF, and every non-key attribute must depend on the entire candidate key rather than only part of it.

The composite primary key is:

PatientID + VisitDate

Partial dependencies:

- PatientID determines PatientName.
- PatientID determines PatientAddress.
- PatientID determines PatientPhone.

These patient attributes depend only on PatientID, not on the entire composite key.

**Required decomposition:**

Separate patient details into a Patient table and retain visit-related information in a Visit table.

### Third Normal Form (3NF)

**Rule:** The table must satisfy 2NF and must not contain transitive dependencies.

A transitive dependency occurs when a non-key attribute depends on another non-key attribute instead of directly depending on the key.

Examples:

- PatientID determines patient details.
- DoctorID determines doctor details.
- DepartmentID determines department details.

**Required decomposition:**

Separate Doctor and Department information into their respective tables. Keep medical visit details in Visit and financial information in Billing.

## Normalized Database Design

The final design consists of five tables.

### Patient

| Column | Key |
|---|---|
| PatientID | Primary Key |
| PatientName | |
| PatientAddress | |
| PatientPhone | Unique |

Stores patient information independently without repeating it for every visit.

### Department

| Column | Key |
|---|---|
| DepartmentID | Primary Key |
| DepartmentName | Unique |


### Doctor

| Column | Key |
|---|---|
| DoctorID | Primary Key |
| DoctorName | |
| DepartmentID | Foreign Key |

Stores doctor information and links each doctor to a department.

### Visit

| Column | Key |
|---|---|
| VisitID | Primary Key |
| PatientID | Foreign Key |
| DoctorID | Foreign Key |
| VisitDate | |
| Diagnosis | |
| Prescription | |
| Status | |

Stores individual patient visit.

### Billing

| Column | Key |
|---|---|
| BillingID | Primary Key |
| VisitID | Foreign Key |
| BillAmount | |


## Entity Relationships

| Parent Entity | Child Entity | Relationship |
|---|---|---|
| Patient | Visit | One-to-Many |
| Doctor | Visit | One-to-Many |
| Department | Doctor | One-to-Many |
| Visit | Billing | One-to-One |


- One patient can have multiple visits.
- One doctor can handle multiple visits.
- One department can have multiple doctors.
- Each visit has one billing record under the current business assumption.