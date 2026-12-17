-- ============================================================================
-- Exercise 3: Insert Sample Rows
-- Concepts: INSERT INTO ... VALUES, multi-row insert, SELECT *
-- ============================================================================

USE PracticeDB;
GO

-- Only insert sample rows if the Employees table is currently empty
IF NOT EXISTS (SELECT 1 FROM dbo.Employees)
BEGIN
    -- Notice we do NOT list EmployeeID because IDENTITY(1,1) fills it automatically!
    INSERT INTO dbo.Employees (FirstName, LastName, Department, Salary, HireDate)
    VALUES
        ('Aarav',  'Sharma', 'Engineering', 75000.00, '2023-03-15'),
        ('Priya',  'Patel',  'Engineering', 82000.00, '2022-07-01'),
        ('Rohan',  'Verma',  'Sales',       55000.00, '2024-01-10'),
        ('Sneha',  'Nair',   'HR',          60000.00, '2021-11-20'),
        ('Vikram', 'Singh',  'Sales',       58000.00, '2023-09-05'),
        ('Ananya', 'Iyer',   'Marketing',   64000.00, '2024-04-12');

    PRINT 'Sample rows inserted into dbo.Employees.';
END
ELSE
BEGIN
    PRINT 'dbo.Employees already has data. Skipping insert.';
END
GO

-- View all rows in the table
SELECT * FROM dbo.Employees;
GO
