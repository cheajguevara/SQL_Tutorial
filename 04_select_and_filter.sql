-- ============================================================================
-- Exercise 4: Query & Filter Data
-- Concepts: SELECT, WHERE, ORDER BY, TOP, LIKE, AND/OR
-- ============================================================================

USE PracticeDB;
GO

-- 1. Select specific columns (better practice than SELECT * in real apps)
SELECT FirstName, LastName, Department, Salary
FROM dbo.Employees;
GO

-- 2. Filter rows with WHERE (only Engineering employees)
SELECT FirstName, LastName, Salary
FROM dbo.Employees
WHERE Department = 'Engineering';
GO

-- 3. Sort results with ORDER BY (highest salary first using DESC)
SELECT FirstName, LastName, Department, Salary
FROM dbo.Employees
ORDER BY Salary DESC;
GO

-- 4. Limit results with TOP (top 3 highest-paid employees)
SELECT TOP 3 FirstName, LastName, Salary
FROM dbo.Employees
ORDER BY Salary DESC;
GO

-- 5. Pattern matching with LIKE (% matches any sequence of characters)
--    Find employees whose FirstName starts with 'A'
SELECT EmployeeID, FirstName, LastName, Department
FROM dbo.Employees
WHERE FirstName LIKE 'A%';
GO
