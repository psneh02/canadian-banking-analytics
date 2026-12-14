-- Canadian Banking Analytics
-- Validate staging data and load the final table.

USE Canadian_Banking_Analytics;
GO

-- Validate staging data before import.
SELECT COUNT(*) AS Total_Records
FROM dbo.PersonalDeposits_Staging;

-- Preview
SELECT TOP 10 *
FROM dbo.PersonalDeposits_Staging;

SELECT DISTINCT Province
FROM dbo.PersonalDeposits_Staging
ORDER BY Province;

SELECT
    MIN(Quarter) AS First_Quarter,
    MAX(Quarter) AS Last_Quarter
FROM dbo.PersonalDeposits_Staging;


SELECT
    Quarter,
    Province,
    COUNT(*) AS Duplicate_Count
FROM dbo.PersonalDeposits_Staging
GROUP BY Quarter, Province
HAVING COUNT(*) > 1;


SELECT
    SUM(CASE WHEN Quarter IS NULL THEN 1 ELSE 0 END) AS Missing_Quarters,
    SUM(CASE WHEN Province IS NULL THEN 1 ELSE 0 END) AS Missing_Provinces,
    SUM(CASE WHEN Deposits_Millions IS NULL THEN 1 ELSE 0 END) AS Missing_Deposits
FROM dbo.PersonalDeposits_Staging;


SELECT
    MIN(Deposits_Millions) AS Minimum_Deposits,
    MAX(Deposits_Millions) AS Maximum_Deposits,
    AVG(CAST(Deposits_Millions AS DECIMAL(18,2))) AS Average_Deposits
FROM dbo.PersonalDeposits_Staging;

-- Run the insert only after reviewing staging checks.
-- Skip if the final table already contains data.
IF NOT EXISTS (SELECT 1 FROM dbo.PersonalDeposits)
INSERT INTO dbo.PersonalDeposits
(
    Quarter,
    Province,
    Deposits_Millions
)
SELECT
    Quarter,
    Province,
    Deposits_Millions
FROM dbo.PersonalDeposits_Staging;

SELECT COUNT(*) AS Final_Table_Records
FROM dbo.PersonalDeposits;

SELECT
    MAX(Quarter) AS Latest_Quarter
FROM dbo.PersonalDeposits;

