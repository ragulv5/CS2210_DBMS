-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Lab Experiment 03: Implementation of different types of SQL functions.

-- -----------------------------------------------------------------------------------------------------------------------------------------
-- STUDENT NAME: RAGUL.V
-- USN: 1RUA24SCS0087
-- SECTION: B
-- -----------------------------------------------------------------------------------------------------------------------------------------
SELECT USER(), 
       @@hostname AS Host_Name, 
       VERSION() AS MySQL_Version, 
       NOW() AS Current_Date_Time;

-- Paste the Output below by execution of above command
-- 07:27:06	SELECT USER(),         @@hostname AS Host_Name,         VERSION() AS MySQL_Version,         NOW() AS Current_Date_Time LIMIT 0, 5000	1 row(s) returned	0.000 sec / 0.000 sec


-- -----------------------------------------------------------------------------------------------------------------------------------------
-- PreCoded Relational Schema and Instance.
-- -----------------------------------------------------------------------------------------------------------------------------------------
CREATE TABLE Employees1 (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10, 2),
    BirthDate DATE,
    HireDate DATE
);
-- OUTPUT
-- 07:28:18	CREATE TABLE Employees1 (     EmployeeID INT PRIMARY KEY AUTO_INCREMENT,     FirstName VARCHAR(50),     LastName VARCHAR(50),     Salary DECIMAL(10, 2),     BirthDate DATE,     HireDate DATE )	0 row(s) affected	0.015 sec

INSERT INTO Employees1 (FirstName, LastName, Salary, BirthDate, HireDate) VALUES
('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'),
('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'),
('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'),
('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15');
-- OUTPUT
-- 07:28:31	INSERT INTO Employees1 (FirstName, LastName, Salary, BirthDate, HireDate) VALUES ('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'), ('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'), ('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'), ('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15')	4 row(s) affected Records: 4  Duplicates: 0  Warnings: 0	0.032 sec

CREATE TABLE Orders1 (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees1(EmployeeID)
);
-- OUTPUT
-- 07:28:47	CREATE TABLE Orders1 (     OrderID INT PRIMARY KEY AUTO_INCREMENT,     OrderDate DATE,     TotalAmount DECIMAL(10, 2),     EmployeeID INT,     FOREIGN KEY (EmployeeID) REFERENCES Employees1(EmployeeID) )	0 row(s) affected	0.047 sec

INSERT INTO Orders1 (OrderDate, TotalAmount, EmployeeID) VALUES
('2024-07-15', 250.00, 1),
('2024-08-10', 175.50, 2),
('2024-09-01', 300.00, 3),
('2024-09-10', 450.75, 1),
('2024-08-25', 123.40, 4);
-- 
-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Print the Information of the Employee and Order Table. [ Hint: SELECT * FROM TABLENAME ]
-- Write the SQL Query below this line.




-- Output: 



-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Number Functions Section
-- ------------------------------------------------------------
/* a. Round Salaries: Round employee salaries to nearest integer */
SELECT EmployeeID, FirstName, LastName, Salary, ROUND(Salary) AS RoundedSalary
FROM Employees;


-- Output: 
-- 07:32:06	SELECT EmployeeID, FirstName, LastName, Salary, ROUND(Salary) AS RoundedSalary FROM Employees LIMIT 0, 5000	4 row(s) returned	0.000 sec / 0.000 sec


/* b. Absolute Values: Show absolute values of salaries */
SELECT EmployeeID, Salary, ABS(Salary) AS AbsSalary
FROM Employees;

-- Output: 
-- 07:32:32	SELECT EmployeeID, Salary, ABS(Salary) AS AbsSalary FROM Employees LIMIT 0, 5000	4 row(s) returned	0.000 sec / 0.000 sec


/* c. Ceiling Values: Get ceiling values of order amounts */
SELECT OrderID, TotalAmount, CEIL(TotalAmount) AS CeilAmount
FROM Orders;

-- Output: 
-- 07:33:18	SELECT OrderID, TotalAmount, CEIL(TotalAmount) AS CeilAmount FROM Orders LIMIT 0, 5000	5 row(s) returned	0.000 sec / 0.000 sec

-- ------------------------------------------------------------
-- Aggregate Functions Section
-- ------------------------------------------------------------
/* a. Count of Employees: Find total number of employees */
SELECT COUNT(*) AS TotalEmployees
FROM Employees;

-- Output: 
-- 07:33:38	SELECT COUNT(*) AS TotalEmployees FROM Employees LIMIT 0, 5000	1 row(s) returned	0.000 sec / 0.000 sec

/* b. Sum of Salaries: Calculate total salary expense */
SELECT SUM(Salary) AS TotalSalaryExpense
FROM Employees;

-- Output: 07:34:00	SELECT SUM(Salary) AS TotalSalaryExpense FROM Employees LIMIT 0, 5000	1 row(s) returned	0.000 sec / 0.000 sec


/* c. Average Order Amount: Find average order value */
SELECT AVG(TotalAmount) AS AvgOrderAmount
FROM Orders;

-- Output: 07:34:27	SELECT AVG(TotalAmount) AS AvgOrderAmount FROM Orders LIMIT 0, 5000	1 row(s) returned	0.000 sec / 0.000 sec


/* d. Max/Min Salary: Find highest and lowest salaries */
SELECT MAX(Salary) AS HighestSalary, MIN(Salary) AS LowestSalary
FROM Employees;

-- Output: 07:35:18	SELECT MAX(Salary) AS HighestSalary, MIN(Salary) AS LowestSalary FROM Employees LIMIT 0, 5000	1 row(s) returned	0.000 sec / 0.000 sec


-- ------------------------------------------------------------
-- Character Functions Section
-- ------------------------------------------------------------
/* a. Case Conversion: Show names in uppercase and lowercase */
SELECT EmployeeID,
       FirstName, LastName,
       UPPER(FirstName) AS First_Upper,
       LOWER(LastName) AS Last_Lower
FROM Employees;

-- Output: 07:35:45	SELECT EmployeeID,        FirstName, LastName,        UPPER(FirstName) AS First_Upper,        LOWER(LastName) AS Last_Lower FROM Employees LIMIT 0, 5000	4 row(s) returned	0.000 sec / 0.000 sec


/* b. Concatenate Names: Create full names */
SELECT EmployeeID,
       CONCAT(FirstName, ' ', LastName) AS FullName
FROM Employees;

-- Output: 07:36:01	SELECT EmployeeID,        CONCAT(FirstName, ' ', LastName) AS FullName FROM Employees LIMIT 0, 5000	4 row(s) returned	0.016 sec / 0.000 sec


/* c. Extract Substring: Get first 3 characters of first names */
SELECT EmployeeID,
       FirstName,
       SUBSTRING(FirstName, 1, 3) AS First3Chars
FROM Employees;

-- Output: 07:36:17	SELECT EmployeeID,        FirstName,        SUBSTRING(FirstName, 1, 3) AS First3Chars FROM Employees LIMIT 0, 5000	4 row(s) returned	0.000 sec / 0.016 sec


-- ------------------------------------------------------------
-- Conversion Functions Section
-- ------------------------------------------------------------
/* Convert String to Date: Convert text to DATE type */
SELECT CAST('2025-12-31' AS DATE) AS DateValue;

-- Output: 07:36:41	SELECT CAST('2025-12-31' AS DATE) AS DateValue LIMIT 0, 5000	1 row(s) returned	0.000 sec / 0.000 sec


-- ------------------------------------------------------------
-- Date Functions Section
-- ------------------------------------------------------------
/* a. Current Date/Time: Get current timestamp */
SELECT NOW() AS NowTime, CURDATE() AS Today, CURRENT_TIMESTAMP AS CurrentTS;

-- Output: 07:37:03	SELECT NOW() AS NowTime, CURDATE() AS Today, CURRENT_TIMESTAMP AS CurrentTS LIMIT 0, 5000	1 row(s) returned	0.015 sec / 0.000 sec


/* b. Extract Year: Get year from order dates */
SELECT OrderID, OrderDate, YEAR(OrderDate) AS OrderYear
FROM Orders;

-- Output: 07:37:22	SELECT OrderID, OrderDate, YEAR(OrderDate) AS OrderYear FROM Orders LIMIT 0, 5000	5 row(s) returned	0.015 sec / 0.000 sec


/* c. Add Months: Add 3 months to order dates */
SELECT OrderID, OrderDate, DATE_ADD(OrderDate, INTERVAL 3 MONTH) AS DatePlus3M
FROM Orders;

-- Output: 07:37:39	SELECT OrderID, OrderDate, DATE_ADD(OrderDate, INTERVAL 3 MONTH) AS DatePlus3M FROM Orders LIMIT 0, 5000	5 row(s) returned	0.000 sec / 0.000 sec


/* d. Days Since Order: Calculate days between order date and now */
SELECT OrderID, OrderDate,
       DATEDIFF(NOW(), OrderDate) AS DaysSinceOrder
FROM Orders;

-- Output: 07:38:02	SELECT OrderID, OrderDate,        DATEDIFF(NOW(), OrderDate) AS DaysSinceOrder FROM Orders LIMIT 0, 5000	5 row(s) returned	0.015 sec / 0.000 sec


-- END of the Task -- 