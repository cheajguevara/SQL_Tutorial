-- ============================================================================
-- Exercise 6: Aggregate Functions & Grouping
-- Concepts: COUNT, SUM, AVG, MIN, MAX, GROUP BY, HAVING
-- ============================================================================

USE PracticeDB;
GO

-- 1. Overall company summary (across all rows)
SELECT
    COUNT(*)    AS TotalEmployees,
    SUM(Salary) AS TotalPayroll,
    AVG(Salary) AS AverageSalary,
    MIN(Salary) AS LowestSalary,
    MAX(Salary) AS HighestSalary
FROM dbo.Employees;
GO

-- 2. Summary per department using GROUP BY
SELECT
    Department,
    COUNT(*)    AS EmployeeCount,
    AVG(Salary) AS AvgDepartmentSalary,
    SUM(Salary) AS TotalDepartmentPayroll
FROM dbo.Employees
GROUP BY Department
ORDER BY AvgDepartmentSalary DESC;
GO

-- 3. Filter grouped results with HAVING (departments with more than 1 employee)
--    Note: WHERE filters rows BEFORE grouping; HAVING filters groups AFTER grouping.
SELECT
    Department,
    COUNT(*) AS EmployeeCount
FROM dbo.Employees
GROUP BY Department
HAVING COUNT(*) > 1;
GO
