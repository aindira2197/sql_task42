CREATE FUNCTION CalculateEmployeeSalary()
RETURNS TABLE
AS
RETURN
(
    SELECT 
        E.EmployeeID,
        E.EmployeeName,
        E.Department,
        E.Salary,
        E.HoursWorked,
        (E.Salary * E.HoursWorked) AS TotalSalary,
        CASE 
            WHEN E.Department = 'Sales' THEN E.Salary * 0.1
            WHEN E.Department = 'Marketing' THEN E.Salary * 0.2
            ELSE 0
        END AS Bonus,
        (E.Salary * E.HoursWorked) + 
        CASE 
            WHEN E.Department = 'Sales' THEN E.Salary * 0.1
            WHEN E.Department = 'Marketing' THEN E.Salary * 0.2
            ELSE 0
        END AS TotalSalaryWithBonus
    FROM 
        Employees E
    WHERE 
        E.HoursWorked > 100
        AND E.Department IN ('Sales', 'Marketing')
);

CREATE TABLE Employees
(
    EmployeeID INT,
    EmployeeName VARCHAR(255),
    Department VARCHAR(255),
    Salary DECIMAL(10, 2),
    HoursWorked INT
);

INSERT INTO Employees (EmployeeID, EmployeeName, Department, Salary, HoursWorked)
VALUES
(1, 'John Doe', 'Sales', 50000.00, 120),
(2, 'Jane Doe', 'Marketing', 60000.00, 150),
(3, 'Bob Smith', 'Sales', 40000.00, 100),
(4, 'Alice Johnson', 'Marketing', 70000.00, 180),
(5, 'Mike Brown', 'Sales', 55000.00, 130);

SELECT * FROM CalculateEmployeeSalary();

CREATE TABLE Departments
(
    DepartmentID INT,
    DepartmentName VARCHAR(255)
);

INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES
(1, 'Sales'),
(2, 'Marketing'),
(3, 'IT');

CREATE TABLE DepartmentBonuses
(
    DepartmentID INT,
    BonusPercentage DECIMAL(5, 2)
);

INSERT INTO DepartmentBonuses (DepartmentID, BonusPercentage)
VALUES
(1, 0.1),
(2, 0.2),
(3, 0.0);

CREATE FUNCTION CalculateDepartmentBonuses()
RETURNS TABLE
AS
RETURN
(
    SELECT 
        D.DepartmentName,
        DB.BonusPercentage,
        E.Salary * DB.BonusPercentage AS BonusAmount
    FROM 
        Employees E
        INNER JOIN Departments D ON E.Department = D.DepartmentName
        INNER JOIN DepartmentBonuses DB ON D.DepartmentID = DB.DepartmentID
    WHERE 
        E.HoursWorked > 100
);

SELECT * FROM CalculateDepartmentBonuses();