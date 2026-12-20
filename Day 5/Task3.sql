--Identify the system databases and the database files; create, rename and drop a user-defined database and take a backup and restore it under another name.

--Identify system databases
SELECT name,database_id,state_desc FROM sys.databases
WHERE database_id<=4 ORDER BY database_id 

--Identify database files
SELECT name AS LogicalName,type_desc AS FileType,
physical_name AS PhysicalPath,size/128 AS SizeMB
FROM sys.master_files
WHERE database_id = DB_ID('master')

--Create a user-defined database
CREATE DATABASE TestDb

--Rename a database
ALTER DATABASE TestDb MODIFY NAME=HospitalTest

--Drop a user-defined database
USE master
DROP DATABASE HospitalTest

--Backup database
BACKUP DATABASE HospitalDB
TO DISK = 'C:\Users\gururaj\Downloads\Hexaware Training\Day 5\Backup\HospitalDB.bak'
WITH INIT,FORMAT, STATS=20, NAME = 'HospitalDB Full Backup',
DESCRIPTION='First Full Backup'

--Restore database under another name
RESTORE DATABASE RestoredDb
FROM DISK = 'C:\Users\gururaj\Downloads\Hexaware Training\Day 5\Backup\HospitalDB.bak'
WITH MOVE 'HospitalDB' TO 'C:\Users\gururaj\Downloads\Hexaware Training\Day 5\Backup\RestoredDb.mdf',
MOVE 'HospitalDB_log' TO 'C:\Users\gururaj\Downloads\Hexaware Training\Day 5\Backup\RestoredDb_log.ldf',
RECOVERY,STATS=10