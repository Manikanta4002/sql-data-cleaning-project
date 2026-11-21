-- =============================================
-- PROJECT: SQL DATA CLEANING - 200 CUSTOMERS
-- AUTHOR: Manikanta
-- TOOL: SQL Server Management Studio
-- =============================================

USE CleaningDB2;
GO
DROP TABLE IF EXISTS Raw_Customers;
DROP TABLE IF EXISTS Clean_Customers;
GO

-- 1. CREATE RAW TABLE (Dirty Data)
CREATE TABLE Raw_Customers (
    CustomerID INT,
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    Age VARCHAR(20),
    Phone VARCHAR(50),
    JoinDate VARCHAR(50)
);
GO

-- 2. GENERATE 200 DIRTY ROWS USING LOOP
DECLARE @i INT = 1;
WHILE @i <= 200
BEGIN
    INSERT INTO Raw_Customers VALUES (
        @i,
        CASE WHEN @i % 5 = 0 THEN '  Customer' + CAST(@i AS VARCHAR) + '  '
             WHEN @i % 3 = 0 THEN 'customer' + CAST(@i AS VARCHAR)
             ELSE 'Customer' + CAST(@i AS VARCHAR) END,
        CASE WHEN @i % 4 = 0 THEN UPPER('customer' + CAST(@i AS VARCHAR) + '@gmail.com')
             ELSE 'customer' + CAST(@i AS VARCHAR) + '@gmail.com' END,
        CASE WHEN @i % 6 = 0 THEN 'hyderabad'
             WHEN @i % 6 = 1 THEN 'HYDERABAD'
             WHEN @i % 6 = 2 THEN 'Bangalore'
             WHEN @i % 6 = 3 THEN 'chennai'
             WHEN @i % 6 = 4 THEN 'MUMBAI'
             ELSE '' END,
        CASE WHEN @i % 10 = 0 THEN 'NULL'
             WHEN @i % 15 = 0 THEN 'abc'
             WHEN @i % 7 = 0 THEN NULL
             ELSE CAST(20 + (@i % 30) AS VARCHAR) END,
        CASE WHEN @i % 8 = 0 THEN NULL
             ELSE '98765' + CAST(10000 + @i AS VARCHAR) END,
        '2024-01-15'
    );
    SET @i = @i + 1;
END
GO

-- 3. ADD 10 DUPLICATES
INSERT INTO Raw_Customers SELECT TOP 10 * FROM Raw_Customers;
GO
SELECT COUNT(*) AS Raw_Total FROM Raw_Customers;
GO

-- 4. CREATE CLEAN TABLE
CREATE TABLE Clean_Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    Age INT,
    Phone VARCHAR(20),
    JoinDate DATE
);
GO

-- 5. CLEANING AND INSERT
INSERT INTO Clean_Customers
SELECT DISTINCT
    CustomerID,
    UPPER(LEFT(LTRIM(RTRIM(CustomerName)),1)) + LOWER(SUBSTRING(LTRIM(RTRIM(CustomerName)),2,100)) AS CustomerName,
    LOWER(TRIM(Email)) AS Email,
    UPPER(LEFT(LOWER(TRIM(City)),1)) + LOWER(SUBSTRING(LOWER(TRIM(City)),2,50)) AS City,
    CASE WHEN Age IN ('NULL','abc','') OR Age IS NULL THEN NULL ELSE CAST(Age AS INT) END AS Age,
    TRIM(Phone) AS Phone,
    TRY_CAST(JoinDate AS DATE) AS JoinDate
FROM Raw_Customers
WHERE CustomerName IS NOT NULL;
GO

-- 6. FILL MISSING VALUES
UPDATE Clean_Customers SET Age = 35 WHERE Age IS NULL;
UPDATE Clean_Customers SET Phone = 'Not Available' WHERE Phone IS NULL OR Phone = '';
DELETE FROM Clean_Customers WHERE City = '' OR City IS NULL;
GO

-- 7. FINAL REPORT
SELECT COUNT(*) AS Clean_Total_Rows FROM Clean_Customers;
SELECT City, COUNT(*) AS Total_Customers, AVG(Age) AS Avg_Age
FROM Clean_Customers
GROUP BY City;
