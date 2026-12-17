-- ============================================================================
-- Exercise 7: Basic Table Relationships & Joins
-- Concepts: FOREIGN KEY, REFERENCES, INNER JOIN, Table Aliases
-- ============================================================================

USE PracticeDB;
GO

-- 1. Create a Projects table that links each project to an Employee
--    via FOREIGN KEY (EmployeeID must exist in dbo.Employees).
IF OBJECT_ID('dbo.Projects', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Projects (
        ProjectID   INT IDENTITY(1,1) PRIMARY KEY,
        ProjectName NVARCHAR(100) NOT NULL,
        EmployeeID  INT           NOT NULL,
        CONSTRAINT FK_Projects_Employees
            FOREIGN KEY (EmployeeID) REFERENCES dbo.Employees(EmployeeID)
    );
    PRINT 'Table dbo.Projects created successfully.';
END
GO

-- 2. Insert sample projects assigned to existing employees (EmployeeID 1, 2, 3)
IF NOT EXISTS (SELECT 1 FROM dbo.Projects)
BEGIN
    INSERT INTO dbo.Projects (ProjectName, EmployeeID)
    VALUES
        ('Website Redesign',     1),
        ('API Migration',        2),
        ('Q3 Sales Campaign',    3),
        ('Database Optimization', 1);
END
GO

-- 3. Combine data from both tables using INNER JOIN
--    Aliases: "p" for Projects, "e" for Employees
SELECT
    p.ProjectID,
    p.ProjectName,
    e.FirstName + ' ' + e.LastName AS AssignedTo,
    e.Department
FROM dbo.Projects AS p
INNER JOIN dbo.Employees AS e
    ON p.EmployeeID = e.EmployeeID
ORDER BY p.ProjectID;
GO
