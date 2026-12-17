-- ============================================================================
-- Exercise 5: Update & Delete Rows Safely
-- Concepts: UPDATE ... SET ... WHERE, DELETE FROM ... WHERE
-- GOLDEN RULE: Always test your WHERE clause with SELECT before UPDATE/DELETE!
-- ============================================================================

USE PracticeDB;
GO

-- 1. Preview the row we want to update (Rohan Verma)
SELECT EmployeeID, FirstName, LastName, Salary
FROM dbo.Employees
WHERE FirstName = 'Rohan' AND LastName = 'Verma';
GO

-- 2. Give Rohan a 10% raise using UPDATE + WHERE
UPDATE dbo.Employees
SET Salary = Salary * 1.10
WHERE FirstName = 'Rohan' AND LastName = 'Verma';
GO

-- 3. Insert a temporary test row so we can practice DELETE safely
INSERT INTO dbo.Employees (FirstName, LastName, Department, Salary, HireDate)
VALUES ('Temp', 'User', 'IT', 40000.00, '2025-01-01');
GO

-- 4. Preview the row before deleting
SELECT * FROM dbo.Employees WHERE FirstName = 'Temp' AND LastName = 'User';
GO

-- 5. Delete ONLY the temporary row using WHERE
DELETE FROM dbo.Employees
WHERE FirstName = 'Temp' AND LastName = 'User';
GO

-- 6. Verify final table state
SELECT EmployeeID, FirstName, LastName, Department, Salary
FROM dbo.Employees
ORDER BY EmployeeID;
GO
