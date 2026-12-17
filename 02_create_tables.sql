-- ============================================================================
-- Exercise 2: Create Tables with Data Types & Constraints
-- Concepts: CREATE TABLE, INT, NVARCHAR, DECIMAL, DATE, IDENTITY, PRIMARY KEY, NOT NULL
-- ============================================================================

USE PracticeDB;
GO

-- Create an Employees table only if it does not already exist.
-- Data types used:
--   INT            : Whole numbers (e.g., 1, 2, 3)
--   NVARCHAR(n)    : Variable-length Unicode text up to n characters
--   DECIMAL(10, 2) : Exact decimal number (10 total digits, 2 after decimal point)
--   DATE           : Calendar date (YYYY-MM-DD)
--
-- Constraints used:
--   IDENTITY(1,1)  : Auto-generates 1, 2, 3... for each new row
--   PRIMARY KEY    : Uniquely identifies every row in the table
--   NOT NULL       : Column cannot be left empty (NULL)
IF OBJECT_ID('dbo.Employees', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Employees (
        EmployeeID  INT IDENTITY(1,1) PRIMARY KEY,
        FirstName   NVARCHAR(50)  NOT NULL,
        LastName    NVARCHAR(50)  NOT NULL,
        Department  NVARCHAR(50)  NOT NULL,
        Salary      DECIMAL(10,2) NOT NULL,
        HireDate    DATE          NOT NULL
    );
    PRINT 'Table dbo.Employees created successfully.';
END
ELSE
BEGIN
    PRINT 'Table dbo.Employees already exists.';
END
GO

-- Verify the table columns and data types
SELECT COLUMN_NAME, DATA_TYPE, IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Employees';
GO
