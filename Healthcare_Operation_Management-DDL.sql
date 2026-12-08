/*
					SQL Project Name : Heathcare Operation Management 
 --------------------------------------------------------------------------------
Table of Contents: DDL
			=> Segment 01: Created a Database 'Heathcare_Operation_ManagementDB'
			=> Segment 02: Created Appropriate Tables with column definition
			=> Segment 03: ALTER, DROP AND MODIFY TABLES & COLUMNS
			=> Segment 04: CREATE CLUSTERED AND NONCLUSTERED INDEX
			=> Segment 05: CREATE SEQUENCE & ALTER SEQUENCE
			=> Segment 06: CREATE A VIEW & ALTER VIEW
			=> Segment 07: CREATE STORED PROCEDURE & ALTER STORED PROCEDURE
			=> Segment 08: CREATE FUNCTION(SCALAR, SIMPLE TABLE VALUED, MULTISTATEMENT TABLE VALUED) & ALTER FUNCTION
			=> Segment 09: CREATE TRIGGER (FOR/AFTER TRIGGER for Stock Management)
			=> Segment 10: CREATE TRIGGER (INSTEAD OF TRIGGER for Business Logic)
*/

/*
==============================  Segment 01  ==============================
	   CHECK DATABASE EXISTANCE & CREATE DATABASE WITH ATTRIBUTES
==========================================================================
*/
USE master
GO
IF EXISTS(SELECT*FROM sys.databases WHERE NAME='Heathcare_Operation_ManagementDB') 
BEGIN
DROP DATABASE Heathcare_Operation_ManagementDB
END;
GO

CREATE DATABASE Heathcare_Operation_ManagementDB
ON PRIMARY(NAME='Heathcare_Operation_ManagementDB_1',
FILENAME='C:\Users\RCP\Desktop\Microsoft program\Microsoft SQL Server\MySQL19.MSSQLSERVER\MYSQL_SERVER\MSSQL\DATA\SQL',
SIZE=25mb,
MAXSIZE=100mb,
FILEGROWTH=5%
)

LOG ON(NAME='Heathcare_Operation_ManagementDB_log_1',
FILENAME='C:\Users\RCP\Desktop\Microsoft program\Microsoft SQL Server\MySQL19.MSSQLSERVER\MYSQL_SERVER\MSSQL\DATA\SQL',
SIZE=2mb,
MAXSIZE=50mb,
FILEGROWTH=1mb);
GO

CREATE DATABASE Heathcare_Operation_ManagementDB
GO

USE Heathcare_Operation_ManagementDB;
GO

/*
==============================  Segment 02  ==============================
		          CREATE TABLES WITH COLUMN DEFINITION 
==========================================================================
*/
--1
CREATE TABLE Departments
(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL,
    Location VARCHAR(50)
);
GO
--2
CREATE TABLE Doctors
(
    DoctorsID INT PRIMARY KEY,
    DoctorsName VARCHAR(50),
    Phone VARCHAR(50),
    Specialization VARCHAR(50),
	 DepartmentID INT NOT NULL,
	 Salary DECIMAL(10,2) CHECK(Salary>0),
  FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);
GO
--3
CREATE TABLE Patients
(
    PatientsID INT PRIMARY KEY,
	DepartmentID INT,
    PatientsName VARCHAR(50),
	Address VARCHAR(50),
	Email VARCHAR(50)UNIQUE,
    Gender CHAR(1) CHECK (Gender IN ('M','F'))                                                                                                                                                        ,
    DateOfBirth DATE,
    Phone VARCHAR(30),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
	

   
);
GO

--4
CREATE TABLE Nurses
(
    NursesID INT PRIMARY KEY,
    NursesName VARCHAR(100),
    Phone VARCHAR(30),
    DepartmentID INT NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);
GO
--5
CREATE TABLE Rooms
(
    RoomsID INT IDENTITY(1,1) PRIMARY KEY,
    RoomsNumber INT NOT NULL,
    RoomType VARCHAR(30) CHECK (RoomType IN('General Ward','Cabin','Single Room','ICU','Burn Unit','Emergency Observation Bed','Labour Room','Dialysis Unit')),
    DailyCharge DECIMAL(10,2) CHECK(DailyCharge > 0),
    RoomStatus VARCHAR (30) DEFAULT 'Available' CHECK (RoomStatus IN ('Available','Occupaid','Maintenance'))
);
GO
--6
CREATE TABLE Appointments
(
    AppointmentID INT,
    PatientsID INT,
    DoctorsID INT,
    AppointmentDate DATETIME NOT NULL,
    Reason VARCHAR (200),
	Status VARCHAR(30) DEFAULT 'Scheduled',
    FOREIGN KEY (PatientsID) REFERENCES Patients(PatientsID),
    FOREIGN KEY (DoctorsID) REFERENCES Doctors(DoctorsID)
);
GO

--7
CREATE TABLE Admissions
(
    AdmissionID INT PRIMARY KEY,
    PatientsID INT NOT NULL,
	RoomsID INT NOT NULL,
    AdmissionDate DATE NOT NULL CHECK(YEAR(AdmissionDate)=YEAR(GETDATE())),
    DischargeDate DATE,
    FOREIGN KEY (PatientsID) REFERENCES Patients(PatientsID),
	FOREIGN KEY (RoomsID) REFERENCES Rooms(RoomsID),
	CONSTRAINT CHK_DischargeDate_AdmissionDate CHECK(DischargeDate >=AdmissionDate),
);
GO
--8
CREATE TABLE Payments
(
    PaymentsID INT IDENTITY PRIMARY KEY,
    PatientsID INT NOT NULL,
    Amount DECIMAL(10,2)CHECK(Amount>0),
    PaymentDate DATE DEFAULT(GETDATE()),
	PaymentMethod VARCHAR (30),
    PaymentStatus VARCHAR (20),
    FOREIGN KEY (PatientsID) REFERENCES Patients(PatientsID),
);
GO
--9
CREATE TABLE Prescriptions
(
    PrescriptionID INT PRIMARY KEY,
    PatientsID INT NOT NULL,
    DoctorsID INT NOT NULL,
	Description VARCHAR (50),
    PrescriptionDate DATE DEFAULT GETDATE(),
    MedicineName NVARCHAR(100)NOT NULL,
	Dosage VARCHAR(50) ,
	Duration VARCHAR(50),
    FOREIGN KEY (PatientsID) REFERENCES Patients(PatientsID),
    FOREIGN KEY (DoctorsID) REFERENCES Doctors(DoctorsID)
);
GO
--10
CREATE TABLE LabTests
(
    LabTestID INT IDENTITY(1,1) PRIMARY KEY,
    PatientsID INT NOT NULL,
    DoctorsID INT NOT NULL,
    TestName VARCHAR(100),
	TestDate DATE NOT NULL DEFAULT GETDATE(),
	Result VARCHAR(500), 
    FOREIGN KEY (PatientsID) REFERENCES Patients(PatientsID),
    FOREIGN KEY (DoctorsID) REFERENCES Doctors(DoctorsID)
);
GO
--11
CREATE TABLE Visitors
(
	VisitorID INT PRIMARY KEY,
	PatientsID INT NOT NULL,
	VisitorName NVARCHAR(50) NOT NULL,
	Phone VARCHAR(20),
	VisitDate DATETIME NOT NULL DEFAULT GETDATE(),
	Relationship VARCHAR(50),
    FOREIGN KEY (PatientsID) REFERENCES Patients(PatientsID),
)
GO
--12
CREATE TABLE Medicines
(
MedicinesID INT PRIMARY KEY,
MedicineForm VARCHAR(30),
Strength VARCHAR(30)
)
GO

/*
==============================  Segment 03  ==============================
		          ALTER, DROP AND MODIFY TABLES & COLUMNS
==========================================================================
*/

--Update column definition (Modify)

ALTER TABLE Patients
ALTER COLUMN Address VARCHAR(50) NOT NULL
GO

--ADD column with DEFAULT CONSTRAINT

ALTER TABLE LabTests
ADD TestStatus VARCHAR(30)NOT NULL DEFAULT 'Pending'
GO

--ADD CHECK CONSTRAINT with defining name

ALTER TABLE Patients
ADD CONSTRAINT CK_PatientsPhone CHECK (Phone LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')
GO

--DROP COLUMN

ALTER TABLE Prescriptions
DROP COLUMN Description
GO

--DROP TABLE

IF OBJECT_ID('Medicines') IS NOT NULL
DROP TABLE Medicines
GO

/*
==============================  Segment 04  ==============================
		          CREATE CLUSTERED AND NONCLUSTERED INDEX
==========================================================================
*/

--Clustered Index

CREATE CLUSTERED INDEX IX_Appointments_Date ON Appointments(AppointmentDate)
GO

--NonClustered Index

CREATE NONCLUSTERED INDEX IX_Doctors_Name ON Doctors(DoctorsName)
GO

/* DROP INDEX EXAMPLE - optional */
-- DROP INDEX IX_Payments_Patient ON Payments;
GO

/*
==============================  Segment 05  ==============================
		          CREATE SEQUENCE & ALTER SEQUENCE
==========================================================================
*/

CREATE SEQUENCE seq_InvoiceID
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    MAXVALUE 1000
    CYCLE
    CACHE 10
GO

--============== ALTER SEQUENCE ============--

ALTER SEQUENCE seq_InvoiceID
	RESTART WITH 100
	INCREMENT BY 5
	MAXVALUE 2000
	CYCLE
	CACHE 9
GO

/*
==============================  Segment 06  ==============================
				  CREATE A VIEW & ALTER VIEW
==========================================================================
*/

--CREATE VIEW WITH ENCRYPTION & SCHEMABINDING

CREATE VIEW VW_DoctorDetails
WITH SCHEMABINDING, ENCRYPTION
AS
SELECT 
	d.DoctorsID, 
	d.DoctorsName, 
	d.Specialization, 
	dp.DepartmentName 
FROM dbo.Doctors d
INNER JOIN dbo.Departments dp  ON d.DepartmentID = dp.DepartmentID
GO


--CREATE VIEW WITH CHECK OPTION

CREATE VIEW VW_CardiologyPatients
AS
SELECT PatientsID, PatientsName, DepartmentID
FROM Patients
WHERE DepartmentID = 1
WITH CHECK OPTION
GO

--============== ALTER VIEW ============--

ALTER VIEW VW_CardiologyPatients
AS
SELECT PatientsID, PatientsName, DepartmentID
FROM Patients
WHERE DepartmentID = 2
GO

/*
==============================  Segment 07  ==============================
            CREATE STORED PROCEDURE & ALTER STORED PROCEDURE
==========================================================================
*/

--SP FOR INSERT WITH OUTPUT PARAMETER & ERROR HANDLING

CREATE PROCEDURE spAddPatient
	@id INT,
	@name VARCHAR(50),
	@phone VARCHAR(50),
	@email VARCHAR(50),
	@address VARCHAR(50),
	@message VARCHAR(50) OUTPUT
AS
BEGIN
	BEGIN TRY
		INSERT INTO Patients(PatientsID,PatientsName, Phone, Email, Address)
		VALUES (@id, @name, @phone, @email, @address)
		SET @message = 'Data Added Successfully!'
	END TRY
	BEGIN CATCH
		SET @message = 'Error: ' + ERROR_MESSAGE()
		RAISERROR(@message, 16, 1)
	END CATCH
END
GO

--SP FOR UPDATE DATA

CREATE PROCEDURE sp_UpdatePatients
	@ID INT,
	@Phone VARCHAR(20)
AS
BEGIN
	UPDATE Patients
	SET Phone = @Phone
	WHERE PatientsID = @ID
END
GO

--SP FOR DELETE DATA

CREATE PROCEDURE spDeletePatients
	@ID INT
AS
BEGIN
	DELETE FROM Patients WHERE PatientsID = @ID
END
GO

--ALTER STORED PROCEDURE

ALTER PROCEDURE sp_UpdatePatients
	@ID INT,
	@Phone VARCHAR(20)
AS
BEGIN
    UPDATE Patients SET Phone=@Phone
    WHERE PatientsID=@ID;
    PRINT 'Patient update completed';
END;
GO

/*
==========================================  Segment 08  ==========================================
	CREATE FUNCTION(SCALAR, SIMPLE TABLE VALUED, MULTISTATEMENT TABLE VALUED) & ALTER FUNCTION
==================================================================================================
*/

--SCALAR FUNCTION

CREATE FUNCTION fn_PatientCount()
RETURNS INT
AS
BEGIN
	DECLARE @Total INT
	SELECT @Total = COUNT(*) FROM Patients 
	RETURN @Total
END
GO

--SIMPLE TABLE VALUED FUNCTION (INLINE)

CREATE FUNCTION fn_PatientPayments(@PatientsID INT)
RETURNS TABLE
AS
RETURN
(
	SELECT PaymentsID, Amount, PaymentDate, PaymentStatus 
	FROM Payments 
	WHERE PatientsID = @PatientsID
)
GO

--MULTISTATEMENT TABLE VALUED FUNCTION

CREATE FUNCTION fn_DoctorAppointments(@DoctorsID INT)
RETURNS @Result TABLE
(
	AppointmentID INT,
	PatientsName VARCHAR(100),
	AppointmentDate DATETIME
)
AS
BEGIN
	INSERT INTO @Result
	SELECT a.AppointmentID,p.PatientsName,a.AppointmentDate
	FROM Appointments a
	INNER JOIN Patients p ON p.PatientsID=a.PatientsID
	WHERE a.DoctorsID = @DoctorsID

	RETURN;
END;
GO

--ALTER FUNCTION
ALTER FUNCTION fn_PatientCount()
RETURNS INT
AS
BEGIN
    DECLARE @Total INT;

    SELECT @Total = COUNT(*)
    FROM Patients
    WHERE Gender = 'F';

    RETURN @Total;
END;
GO

/*
==============================  Segment 09  ==============================
				CREATE TRIGGER (FOR/AFTER TRIGGER)
==========================================================================
*/

--AFTER INSERT TRIGGER FOR Admission.

CREATE TRIGGER tr_UpdateRoomAfterAdmission
ON Admissions
AFTER INSERT
AS
BEGIN
UPDATE R
SET RoomStatus = 'Occupaid'
FROM Rooms AS R
INNER JOIN inserted AS I
ON R.RoomsID=I.RoomsID
	PRINT 'RoomStatus updated after admission.'
END
GO

--AFTER UPDATE/DELETE TRIGGER FOR Admissions

CREATE TRIGGER tr_UpdateRoomAfterAdmissionDelete
ON Admissions
AFTER DELETE
AS
BEGIN
	UPDATE r
	SET RoomStatus = 'Available'
	FROM Rooms r
	INNER JOIN deleted d ON r.RoomsID = d.RoomsID
	
	PRINT 'Room status checked after admission deletion.'
END
GO

--ALTER TRIGGER

ALTER TRIGGER tr_UpdateRoomAfterAdmission
ON Appointments
FOR INSERT
AS
BEGIN
	UPDATE Appointments
	SET Status = 'scheduled'
     WHERE AppointmentID IN(
	 SELECT AppointmentID
	 FROM inserted )
	 PRINT'Appointment status updeted automatically.'
END
GO

/*
==============================  Segment 10  ==============================
				CREATE TRIGGER (INSTEAD OF TRIGGER)
==========================================================================
*/

--INSTEAD OF DELETE TRIGGER 

CREATE TRIGGER tr_PreventPatientDelete
ON Patients
INSTEAD OF DELETE
AS
BEGIN
	PRINT 'Deletion attempt for patientID.'
	PRINT 'Patient records cannot be deleted directly.'
	ROLLBACK TRANSACTION
END
GO

--TESTING INSTEAD OF TRIGGER 

DELETE FROM Patients WHERE PatientsID = 1 
GO

--ALTER TRIGGER (INSTEAD OF)

ALTER TRIGGER tr_PreventPatientDelete
ON Patients
INSTEAD OF DELETE
AS
BEGIN
	SELECT 'Direct patient deletion is prohibited. ' + CAST(PatientsID AS VARCHAR)
	FROM deleted
	
	RAISERROR('Direct deletion is not allowed!', 16, 1)
END
GO

