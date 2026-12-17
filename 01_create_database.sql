-- ============================================================================
-- Exercise 1: Create & Select a Practice Database
-- Concepts: CREATE DATABASE, USE, GO, DB_NAME()
-- ============================================================================

-- 1. Create a new database named PracticeDB (only if it doesn't exist yet).
--    Think of a database as a folder/container that will hold all your tables.
IF DB_ID('PracticeDB') IS NULL
BEGIN
    CREATE DATABASE PracticeDB;
END
GO

-- 2. Switch your current session to use the new database.
--    By default, SSMS connects to the "master" system database.
--    Always run USE <DatabaseName> before creating tables so they go in the right place!
USE PracticeDB;
GO

-- 3. Verify which database is currently active.
SELECT DB_NAME() AS CurrentDatabase;
GO
