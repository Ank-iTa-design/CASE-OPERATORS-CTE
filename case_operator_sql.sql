use mydb;
SELECT
    EmployeeName,
    Salary,
    CASE
        WHEN Salary > 50000 THEN 'High Salary'
        WHEN Salary BETWEEN 30000 AND 50000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS Salary_Category
FROM employees_dataset;

SELECT
    EmployeeName,
    Salary,
    CASE
        WHEN Salary > 60000 THEN '20% Bonus'
        WHEN Salary BETWEEN 40000 AND 60000 THEN '10% Bonus'
        ELSE '5% Bonus'
    END AS Bonus_Category
FROM mydb.employees_dataset;

SELECT
    EmployeeName,
    Department,
    CASE
        WHEN Department = 'IT' THEN 'Technology'
        WHEN Department = 'HR' THEN 'Human Resources'
        WHEN Department = 'Sales' THEN 'Sales Team'
        ELSE 'Other Department'
    END AS Department_Label
FROM mydb.employees_dataset;

SELECT
    EmployeeName,
    Salary,
    CASE
        WHEN Salary > 70000 THEN 'Excellent'
        WHEN Salary BETWEEN 40000 AND 70000 THEN 'Good'
        ELSE 'Average'
    END AS Performance_Category
FROM mydb.employees_dataset;

WITH HighSalary AS
(
    SELECT *
    FROM mydb.employees_dataset
    WHERE Salary > 50000
)
SELECT *
FROM HighSalary;

WITH ITEmployees AS
(
    SELECT *
    FROM mydb.employees_dataset
    WHERE Department = 'IT'
)
SELECT *
FROM ITEmployees;

WITH DepartmentSalary AS
(
    SELECT
        Department,
        SUM(Salary) AS Total_Salary
    FROM mydb.employees_dataset
    GROUP BY Department
)
SELECT *
FROM DepartmentSalary;

WITH YoungEmployees AS
(
    SELECT
        EmployeeName,
        TIMESTAMPDIFF(YEAR, DateOfBirth, CURDATE()) AS Age,
        Department
    FROM mydb.employees_dataset
)
SELECT *
FROM YoungEmployees
WHERE Age < 30;

WITH TopEmployees AS
(
    SELECT *
    FROM mydb.employees_dataset
    ORDER BY Salary DESC
    LIMIT 5
)
SELECT *
FROM TopEmployees;









