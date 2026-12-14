-- Canadian Banking Analytics
-- Reporting views used by Power BI.

USE Canadian_Banking_Analytics;
GO

-- Check latest reporting quarter
SELECT
    MAX(Quarter) AS Latest_Quarter
FROM dbo.PersonalDeposits;

-- Create or update reporting view
GO
CREATE OR ALTER VIEW dbo.vw_LatestProvincialDeposits
AS
WITH LatestQuarter AS
(
    SELECT MAX(Quarter) AS Latest_Quarter
    FROM dbo.PersonalDeposits
),
LatestDeposits AS
(
    SELECT
        pd.Province,
        pd.Quarter,
        pd.Deposits_Millions
    FROM dbo.PersonalDeposits pd
    INNER JOIN LatestQuarter lq
        ON pd.Quarter = lq.Latest_Quarter
)
SELECT
    Province,
    Quarter,
    Deposits_Millions,
    SUM(Deposits_Millions) OVER () AS Total_Deposits,
    ROUND(
        Deposits_Millions * 100.0 /
        NULLIF(SUM(Deposits_Millions) OVER (), 0),
        2
    ) AS Provincial_Share_Percent
FROM LatestDeposits;
GO

-- Review view results
SELECT *
FROM dbo.vw_LatestProvincialDeposits
ORDER BY Deposits_Millions DESC;

-- Create or update reporting view
GO
CREATE OR ALTER VIEW dbo.vw_ProvincialHistoricalSummary
AS
WITH RankedDeposits AS
(
    SELECT
        Province,
        Quarter,
        Deposits_Millions,

        ROW_NUMBER() OVER
        (
            PARTITION BY Province
            ORDER BY Quarter ASC
        ) AS First_Quarter_Rank,

        ROW_NUMBER() OVER
        (
            PARTITION BY Province
            ORDER BY Quarter DESC
        ) AS Latest_Quarter_Rank

    FROM dbo.PersonalDeposits
),
ProvincialSummary AS
(
    SELECT
        Province,

        MAX(CASE
            WHEN First_Quarter_Rank = 1
            THEN Quarter
        END) AS First_Quarter,

        MAX(CASE
            WHEN First_Quarter_Rank = 1
            THEN Deposits_Millions
        END) AS First_Deposits,

        MAX(CASE
            WHEN Latest_Quarter_Rank = 1
            THEN Quarter
        END) AS Latest_Quarter,

        MAX(CASE
            WHEN Latest_Quarter_Rank = 1
            THEN Deposits_Millions
        END) AS Latest_Deposits,

        ROUND(
            AVG(CAST(Deposits_Millions AS DECIMAL(18,2))),
            2
        ) AS Average_Deposits,

        MIN(Deposits_Millions) AS Minimum_Deposits,
        MAX(Deposits_Millions) AS Maximum_Deposits

    FROM RankedDeposits
    GROUP BY Province
)
SELECT
    Province,
    First_Quarter,
    First_Deposits,
    Latest_Quarter,
    Latest_Deposits,
    Average_Deposits,
    Minimum_Deposits,
    Maximum_Deposits,

    Latest_Deposits - First_Deposits AS Absolute_Growth,

    ROUND(
        (Latest_Deposits - First_Deposits)
        * 100.0 / NULLIF(First_Deposits, 0),
        2
    ) AS Overall_Growth_Percent

FROM ProvincialSummary;
GO

-- Review view results
SELECT *
FROM dbo.vw_ProvincialHistoricalSummary
ORDER BY Latest_Deposits DESC;

-- Create or update reporting view
GO
CREATE OR ALTER VIEW dbo.vw_QuarterlyDepositChanges
AS
WITH QuarterlyChanges AS
(
    SELECT
        Province,
        Quarter,
        Deposits_Millions,

        LAG(Deposits_Millions) OVER
        (
            PARTITION BY Province
            ORDER BY Quarter
        ) AS Previous_Quarter_Deposits

    FROM dbo.PersonalDeposits
)
SELECT
    Province,
    Quarter,
    Deposits_Millions,
    Previous_Quarter_Deposits,

    Deposits_Millions - Previous_Quarter_Deposits
        AS Absolute_Change,

    ROUND(
        (Deposits_Millions - Previous_Quarter_Deposits)
        * 100.0 / NULLIF(Previous_Quarter_Deposits, 0),
        2
    ) AS Growth_Percent

FROM QuarterlyChanges;
GO

-- Review view results
SELECT *
FROM dbo.vw_QuarterlyDepositChanges
WHERE Quarter IN ('2026Q1', '2026Q2')
ORDER BY Province, Quarter;

-- Validate view record counts
SELECT
    'Latest Provincial Deposits' AS View_Name,
    COUNT(*) AS Total_Records
FROM dbo.vw_LatestProvincialDeposits

UNION ALL

SELECT
    'Historical Provincial Summary',
    COUNT(*)
FROM dbo.vw_ProvincialHistoricalSummary

UNION ALL

SELECT
    'Quarterly Deposit Changes',
    COUNT(*)
FROM dbo.vw_QuarterlyDepositChanges;

