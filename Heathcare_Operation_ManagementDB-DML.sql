/*

					SQL Project Name : Healthcare Operation Management (HOM)


 --------------------------------------------------------------------------------
Table of Contents: DML
=> Part 01: INSERT DATA USING INSERT INTO KEYWORD

=> Part 02: INSERT DATA THROUGH STORED PROCEDURE
         => INSERT DATA THROUGH STORED PROCEDURE WITH AN OUTPUT PARAMETER

=> Part 03: UPDATE DELETE DATA THROUGH STORED PROCEDURE
         => UPDATE DATA THROUGH STORED PROCEDURE
         => DELETE DATA THROUGH STORED PROCEDURE
         => STORED PROCEDURE WITH TRY CATCH AND RAISE ERROR

=> Part 04: INSERT UPDATE DELETE DATA THROUGH VIEW
         => INSERT DATA THROUGH VIEW
         => UPDATE DATA THROUGH VIEW
         => DELETE DATA THROUGH VIEW

=> Part 05: RETRIEVE DATA USING FUNCTION
         => SCALAR FUNCTION
         => SIMPLE TABLE VALUED FUNCTION
         => MULTISTATEMENT TABLE VALUED FUNCTION

=> Part 06: TEST TRIGGER
         => FOR/AFTER TRIGGER ON TABLE
         => INSTEAD OF TRIGGER ON TABLE
         => INSTEAD OF TRIGGER ON VIEW

=> Part 07: QUERY

*/

/*
==============================  SECTION 01  ==============================
					INSERT DATA USING INSERT INTO KEYWORD
==========================================================================
*/

USE Heathcare_Operation_ManagementDB
GO

---1. Insert Data Departments Table

INSERT INTO Departments (DepartmentID, DepartmentName, Location)
VALUES (1,'Cardiology','Floor 1'),
       (2,'Psychiatry','Floor 2'),
       (3,'Neurology','Floor 3'),
       (4,'Gynecology','Floor 4'),
       (5,'Emergency','Floor 5'),
	   (6,'Dermatology','Floor 6'),
	   (7,'ENT (Ear, Nose and Throat)','Floor 7'),
	   (8,'Orthopedics','Floor 8'),
	   (9,'	General Medicine','Ground Floor')

---2. Insert Data Doctors Table

INSERT INTO Doctors (DoctorsID, DoctorsName, Phone, Specialization, DepartmentID,Salary)
VALUES 
(101,'Dr.Noor',01899553354,'Cardiology',1,26500),
(102,'Dr.MD.Manaf',01899553354,'Psychiatry',2,27500),
(103,'Dr.kiron',01899553354,'Neurology',3,28800),
(104,'Dr.Nondini',01899553354,'Gynecology',4,30000),
(105,'Dr.Milon',01899553354,'Emergency',5,29400),
(106,'Dr.Robiul',01899553354,'Dermatology',6,68500),
(107,'Dr.Shalom',01899553354,'ENT (Ear, Nose and Throat)',7,45500),
(108,'Dr.Beauty Rani',01899553354,'Orthopedics',8,26300),
(109,'Dr.Trina',01899553354,'General Medicine',9,54100);

---3. Insert Data Patients Table

INSERT INTO Patients
(PatientsID, DepartmentID, PatientsName, Address, Email, Gender, DateOfBirth,Phone)
VALUES 
(201,1,'Rina','Dhaka','Rina@gmail.com','F','1990-01-08',01234568875),
(202,2,'Mina','Mymensing','mina@gmail.com','F','1980-02-03',01234569025),
(203,3,'Rahim','Feni','Rahim@gmail.com','M','1990-05-06',01234569855)




---4. Insert Data Nurses Table

INSERT INTO Nurses (NursesID, NursesName, Phone, DepartmentID)
VALUES (301,'Rahim','01811111111',1),
       (302,'Karim','01822222222',2),
       (303,'Sadia','01833333333',3),
       (304,'Hasan','01844444444',4),
       (305,'Mitu','01855555555',5),
       (306,'Mina','01866666666',6),
       (307,'Arif','01877777777',7),
       (308,'Rina','01888888888',8);

---5. Insert Data Rooms Table

INSERT INTO Rooms (RoomsID, RoomsNumber, RoomType,DailyCharge,RoomStatus)
VALUES 
(401,1,'Cabin',100,'Available'),
(402,2,'General Ward',50,'Available'),
(403,3,'Burn Unit',150,'Maintenance'),
(404,4,'Dialysis Unit',200,'Occupaid')

---6. Insert Data Appointments Table

INSERT INTO Appointments (AppointmentID, PatientsID, DoctorsID, AppointmentDate, Reason,Status) 
VALUES 
(11,201,101,'2025-05-03','Heart checkup','Booking'),
(12,202,103,'2025-06-02','Neurological consultation','Schedule'),
(13,203,102,'2025-07-06',' CBC checkup','Schedule')


---7. Insert Data Admissions Table

INSERT INTO Admissions(AdmissionID, PatientsID, RoomsID, AdmissionDate,DischargeDate)
VALUES 
(501,201,2,'2025-05-05','2025-05-05'),
(501,202,1,'2025-06-06','2025-06-15'),
(501,203,1,'2025-07-07','2025-07-08')


---8. Insert Data Payments Table

INSERT INTO Payments (PaymentsID, PatientsID, Amount, PaymentDate, PaymentMethod,PaymentStatus) 
VALUES 
(601,201,4000,'2025-05-05','Cash','Paid'),
(601,202,3000,'2025-06-15','Card','Paid'),
(601,203,5000,'2025-07-08','Bkash','Paid')

---9. Insert Data Prescriptions Table

INSERT INTO Prescriptions (PrescriptionID, PatientsID, DoctorsID, PrescriptionDate, MedicineName,Dosage,Duration) 
VALUES 
(701,201,101,'2025-04-06','Aspirin','500 mg','3 Days'),
(702,202,103,'2025-02-02','topiramate','One tablet daily','7 Days'),
(703,203,102,'2025-07-04','vitamin B12','Two tablet daily','1 Month')


---10. Insert Data LabTests Table

INSERT INTO LabTests (LabTestID, PatientsID, DoctorsID,TestName,TestDate,Result)
VALUES
(801,201,101,'ECG','2025-05-05','Normal'),
(802,202,101,'CT Scan','2025-06-07','Pending report'),
(803,203,101,'CBC Test','2025-07-08','Normal')



----11. Insert Data Visitors Table

INSERT INTO Visitors (VisitorID, PatientsID,VisitorName,Phone,VisitDate,Relationship)
VALUES 
(901,201,'Roksana',01999552245,'2025-05-05','Sister'),
(901,201,'Sohana',01996532245,'2025-06-07','Aunt'),
(901,201,'Rana',01717114654,'2025-05-05','Cousin')
GO

-- Verify inserted data
SELECT * FROM Departments;
SELECT * FROM Doctors;
SELECT * FROM Patients;
SELECT * FROM Nurses;
SELECT * FROM Rooms;
SELECT * FROM Appointments;
SELECT * FROM Admissions;
SELECT * FROM Payments;
SELECT * FROM Prescriptions;
SELECT * FROM LabTests;
SELECT * FROM Visitors;
GO

/*
==============================  SECTION 02  ==============================
                  INSERT DATA THROUGH STORED PROCEDURE
==========================================================================
*/

--INSERT DATA THROUGH STORED PROCEDURE WITH AN OUTPUT PARAMETER

DECLARE @ResultMessage VARCHAR(50)
EXEC spInsertPatients
    @id = 204, 
    @name = 'Karim', 
    @phone = '01712885668', 
    @email = 'karim@gmail.com', 
    @address = 'Dhanmondi', 
    @message = @ResultMessage OUTPUT
PRINT 'Status: ' + @ResultMessage
GO

SELECT * FROM Patients WHERE PatientsID = 204
GO

--INSERT DATA USING SEQUENCE VALUE

INSERT INTO Payments (PaymentsID, PatientsID, PaymentDate, Amount,PaymentMethod,PaymentStatus) 
VALUES (NEXT VALUE FOR seq_InvoiceID, 204, GETDATE(), 2650.00,'Cash','Paid')
GO

SELECT * FROM Payments WHERE PaymentsID = 204
GO

/*
==============================  SECTION 03  ==============================
               UPDATE DELETE DATA THROUGH STORED PROCEDURE
==========================================================================
*/

--UPDATE DATA THROUGH STORED PROCEDURE

EXEC sp_UpdatePatients 
    @PatientsID = 201, 
    @Phone = '01015867425';
GO

SELECT PatientsID, PatientsName, Phone
FROM Patients
WHERE PatientsID = 201
GO

--DELETE DATA THROUGH STORED PROCEDURE

INSERT INTO Patients (PatientsID, PatientsName, Phone, Address)
VALUES (201, 'Temp User', '01234568875', 'Test Address')
GO

EXEC spDeletePatients @PatientsID = 204
GO

SELECT * FROM Patients WHERE PatientsID = 204
GO

--STORED PROCEDURE WITH TRY CATCH AND RAISE ERROR

DECLARE @ResultMessage VARCHAR(50);

BEGIN TRY
    EXEC spAddPatient
        @id = 201,
        @name = 'Duplicate Patient',
        @phone = '01711111111',
        @email = 'duplicate@example.com',
        @address = 'Dhaka',
        @message = @ResultMessage OUTPUT;
        
    PRINT @outputMsg
END TRY
BEGIN CATCH
    SELECT 
        ERROR_NUMBER() AS [Error Number],
        ERROR_MESSAGE() AS [Error Message],
        ERROR_SEVERITY() AS [Severity]
        
    PRINT 'Error Caught: This patient ID already exist.'
END CATCH
GO

/*
==============================  SECTION 04  ==============================
		        INSERT UPDATE DELETE DATA THROUGH VIEW
==========================================================================
*/

--INSERT DATA THROUGH VIEW 

INSERT INTO VW_CardiologyPatients
    (PatientsID, PatientsName, DepartmentID)
VALUES
    (205, 'Sadia Rahman', 1);
GO

SELECT * FROM Patients WHERE PatientsID = 205
GO

--UPDATE DATA THROUGH VIEW 

UPDATE VW_CardiologyPatients
SET PatientsName = 'Sadia Akter'
WHERE PatientsID = 205;
GO

SELECT * FROM VW_CardiologyPatients WHERE PatientsID = 205
GO

--DELETE DATA THROUGH VIEW

DELETE FROM VW_CardiologyPatients
WHERE PatientsID = 205
GO

SELECT * FROM Patients WHERE PatientsID = 205
GO

/*
=========================================  SECTION 05  =========================================
     RETREIVE DATA USING FUNCTION(SCALAR, SIMPLE TABLE VALUED, MULTISTATEMENT TABLE VALUED)
================================================================================================
*/

--RETRIEVE DATA USING SCALAR FUNCTION

SELECT PaymentsID, PaymentMethod, Amount, 
       dbo.fn_GetCurrentAmount(PaymentsID) AS AdjustedAmount
FROM Payments
WHERE PaymentsID = 601
GO

--RETRIEVE DATA USING SIMPLE TABLE VALUED FUNCTION

SELECT * FROM dbo.fn_PatientPayments(2)
GO

--RETRIEVE DATA USING MULTISTATEMENT TABLE VALUED FUNCTION

SELECT * FROM dbo.fn_DoctorAppointments('2025-05-04')
GO

--USING FUNCTION IN A JOIN

SELECT
    F.AppointmentID,F.PatientsName,F.AppointmentDate,
    D.DoctorsName,D.Specialization
FROM dbo.fn_DoctorAppointments(201) AS F
INNER JOIN Doctors AS D
    ON D.DoctorsID = 201;
GO

/*
=========================================  SECTION 06  =========================================
        TEST TRIGGER (FOR/AFTER TRIGGER ON TABLE, INSTEAD OF TRIGGER ON TABLE & VIEW)
================================================================================================
*/

--TEST AFTER/FOR INSERT TRIGGER

SELECT AdmissionID, PatientsID, RoomsID,AdmissionDate, DischargeDate FROM Admissions WHERE AdmissionID = 501;
INSERT INTO Admissions
    (AdmissionID, PatientsID, RoomsID,AdmissionDate, DischargeDate) 
VALUES (505, 102, 2, CAST(GETDATE() AS DATE), NULL);

SELECT AdmissionID, PatientsID, RoomsID,AdmissionDate, DischargeDate FROM Admissions WHERE AdmissionID = 501;
GO

-- TEST AFTER DELETE TRIGGER 

DELETE FROM Admissions WHERE AdmissionID = 502;

SELECT RoomsID, RoomsNumber, RoomStatus FROM Rooms WHERE RoomsID = 2;
GO

--TEST INSTEAD OF TRIGGER ON TABLE 

BEGIN TRY
    DELETE FROM Patients WHERE PatientsID = 201
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS SecurityAlert;
END CATCH
GO

--TEST INSTEAD OF TRIGGER ON VIEW

CREATE TRIGGER tr_ViewInsteadOfDelete
ON VW_Patients
INSTEAD OF DELETE
AS
BEGIN
    PRINT 'Deleting from View is not allowed. Delete from base table instead...'
    DELETE FROM Patients WHERE PatientsID IN (SELECT PatientsID FROM deleted)
END
GO

DELETE FROM VW_CardiologyPatients WHERE PatientsID = 202;
GO

/*
==============================  SECTION 07  ==============================
                                 QUERY
==========================================================================
*/

--SELECT FROM TABLE

SELECT * FROM Prescriptions
GO

--SELECT FROM VIEW

SELECT * FROM VW_CardiologyPatients
GO

--SELECT INTO

SELECT * INTO #LabTestsPendingreport
FROM LabTests
GO
SELECT * FROM #LabTestsPendingreport
GO

--IMPLICIT JOIN WITH WHERE BY CLAUSE, ORDER BY CLAUSE

SELECT
    P.PatientsName,D.DepartmentName, P.Phone
FROM Patients P, Departments D
WHERE P.DepartmentID = D.DepartmentID
ORDER BY P.PatientsName ASC;
GO

--INNER JOIN WITH GROUP BY CLAUSE

SELECT
    D.DepartmentName,
    COUNT(P.PatientsID) AS TotalPatients
FROM Departments D
INNER JOIN Patients P
    ON D.DepartmentID = P.DepartmentID
GROUP BY D.DepartmentName;
GO

--OUTER JOIN

SELECT dd.DepartmentName, d.DoctorsName
FROM Departments dd
LEFT OUTER JOIN Doctors d ON d.DepartmentID = dd.DepartmentID
GO

--CROSS JOIN

SELECT p.PatientsName, d.DepartmentName
FROM Patients p
CROSS JOIN Departments d
GO

--TOP CLAUSE WITH TIES

SELECT TOP 3 WITH TIES PaymentStatus, Amount
FROM Payments
ORDER BY Amount DESC
GO

--DISTINCT

SELECT DISTINCT Address FROM Patients
GO

--COMPARISON, LOGICAL(AND OR NOT) & BETWEEN OPERATOR

SELECT * FROM Payments
WHERE (Amount BETWEEN 2 AND 100) AND NOT PatientsID = 203
GO

--LIKE, IN, NOT IN, OPERATOR & IS NULL CLAUSE

SELECT * FROM Patients
WHERE PatientsName LIKE 'R%' OR Address IN ('Dhaka', 'Gazipur') AND Phone IS NOT NULL
GO

--OFFSET FETCH

SELECT * FROM Appointments
ORDER BY AppointmentID
OFFSET 2 ROWS FETCH NEXT 3 ROWS ONLY
GO

--UNION

SELECT PatientsName AS Name, 'Patient' AS Role FROM Patients
UNION
SELECT VisitorName, 'Visitor' FROM Visitors
GO

--EXCEPT INTERSECT

SELECT Phone FROM Patients
INTERSECT
SELECT Phone FROM Visitors
GO

--AGGREGATE FUNCTIONS

SELECT 
	COUNT(*) AS TotalSales, 
	SUM(Amount) AS TotalRevenue, 
	AVG(Amount) AS AverageSale 
FROM Payments
GO

--GROUP BY & HAVING CLAUSE

SELECT PrescriptionID, COUNT(*) AS ItemCount
FROM Prescriptions
GROUP BY PatientsID
HAVING COUNT(*) > 1
GO

--ROLLUP & CUBE OPERATOR

SELECT PaymentsID, PatientsID, SUM(Amount) AS AmountSum
FROM Payments
GROUP BY ROLLUP (PaymentsID, PatientsID)
GO

--GROUPING SETS

SELECT PaymentsID, PatientsID, SUM(Amount)
FROM Payments
GROUP BY GROUPING SETS (PatientsID, PaymentsID, ())
GO

--SUB-QUERIES (INNER, CORRELATED)

SELECT *
FROM Doctors
WHERE DoctorsID IN(
SELECT DoctorsID
FROM Patients
)
GO

--EXISTS

SELECT MedicineName FROM Prescriptions P
WHERE EXISTS (SELECT 1 FROM Patients PP WHERE PP.PatientsID = P.PatientsID)
GO

--CTE

WITH RoomsCTC 
AS
(
SELECT * FROM Rooms 
WHERE RoomsID =3
)
SELECT * FROM RoomsCTC
GO

--MERGE

CREATE TABLE #NewPatients
(
    PatientsID INT,
    PatientsName VARCHAR(50),
    
)
GO

INSERT INTO #NewPatients (PatientsID, PatientsName)
VALUES (207, 'Mariam Zaman'),
       (106, 'Md.Rayhan')
GO

MERGE Patients AS TARGET 
USING #NewPatients AS SOURCE
ON TARGET.PatientsID = SOURCE.PatientsID
WHEN NOT MATCHED THEN 
INSERT (PatientsID, PatientsName, Gender,DateOfBirth)
VALUES (SOURCE.PatientsID, SOURCE.PatientsName,'M','2022-02-02');
GO

SELECT * FROM Patients WHERE PatientsID IN (205, 206)
GO

DROP TABLE #NewPatients
GO

--BUILT IN FUNCTION

SELECT AppointmentDate, GETDATE() AS QueryDate, LEN(AppointmentDate) AS NameLength FROM Appointments
GO

--CASE

SELECT RoomsID,
CASE 
    WHEN DailyCharge < 200 THEN 'Low'
    WHEN DailyCharge BETWEEN 200 AND 600 THEN 'Medium'
    ELSE 'High'
END AS MiniumLevel
FROM Rooms
GO

--IIF

SELECT DailyCharge, IIF(DailyCharge > 500, 'Enough','Count more') AS Decision FROM Rooms
GO

--COALESCE & ISNULL

SELECT PatientsName, COALESCE(Phone, 'N/A') AS Contact FROM Patients
GO

--WHILE

DECLARE @i INT = 1
WHILE @i <= 3
BEGIN
    PRINT 'Counting Loop: ' + CAST(@i AS VARCHAR)
    SET @i = @i + 1
END
GO

--GROPING FUNCTION

SELECT RoomsID, GROUPING(RoomsID) AS IsTotal, SUM(RoomType)
FROM Rooms
GROUP BY ROLLUP(RoomsID)
GO

--RANKING FUNCTION

SELECT PaymentsID, Amount,
RANK() OVER(ORDER BY Amount DESC) AS Total
FROM Payments
GO

--IF ELSE & PRINT

DECLARE @total MONEY
SELECT @total = SUM(Amount) FROM Payments
IF @total > 50000 
	PRINT 'Great Performance'
ELSE 
	PRINT 'Checkup the Management.'
GO

--TRY CATCH

BEGIN TRY
    INSERT INTO LabTests (LabTestID) VALUES (1) 
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS ErrorMsg
END CATCH
GO

--GOTO

DECLARE @val INT = 1
IF @val = 1 GOTO LabelSuccess
PRINT 'Skipped'
LabelSuccess:
PRINT 'Jumped using GOTO'
GO

--WAITFOR

PRINT 'WAIT 5 SEC...'
WAITFOR DELAY '00:00:05'
SELECT * FROM Payments
GO

--SYSTEM STORED PROCEDURE(sp_helptext)

EXEC sp_helptext 'VW_DoctorDetails'
GO

--RANSACTION WITH SAVE POINT

BEGIN TRANSACTION
    UPDATE Payments SET Amount = 3000 WHERE PaymentsID = 601
    SAVE TRANSACTION Point1
    DELETE FROM Rooms WHERE RoomsID = 2
ROLLBACK TRANSACTION Point1 
COMMIT
GO