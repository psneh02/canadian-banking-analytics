-- Canadian Banking Analytics
-- Latest balances, shares and rankings.

USE Canadian_Banking_Analytics;
GO

-- provincial balances
SELECT
    Province,
    Deposits_Millions
FROM dbo.PersonalDeposits
WHERE Quarter = '2026Q2'
ORDER BY Deposits_Millions DESC;

-- latest-quarter deposit shares
WITH LatestQuarter AS
(
    SELECT MAX(Quarter) AS Quarter
    FROM dbo.PersonalDeposits
),
QuarterlyTotal AS
(
    SELECT SUM(d.Deposits_Millions) AS Total_Deposits
    FROM dbo.PersonalDeposits AS d
    INNER JOIN LatestQuarter AS l
        ON d.Quarter = l.Quarter
)
SELECT
    d.Quarter,
    d.Province,
    d.Deposits_Millions,
    ROUND(
        d.Deposits_Millions * 100.0 / qt.Total_Deposits,
        2
    ) AS Deposit_Share_Percent
FROM dbo.PersonalDeposits AS d
INNER JOIN LatestQuarter AS l
    ON d.Quarter = l.Quarter
CROSS JOIN QuarterlyTotal AS qt
ORDER BY Deposit_Share_Percent DESC;

-- Total deposits
SELECT
    SUM(Deposits_Millions) AS Total_Deposits_Millions
FROM dbo.PersonalDeposits
WHERE Quarter = '2026Q2';

-- Provincial rank for two quarters
SELECT
    Quarter,
    Province,
    Deposits_Millions,

    RANK() OVER
    (
        PARTITION BY Quarter
        ORDER BY Deposits_Millions DESC
    ) AS Province_Rank

FROM dbo.PersonalDeposits
WHERE Quarter IN ('2026Q1', '2026Q2')
ORDER BY Quarter, Province_Rank;

-- Dense rank for comparison
SELECT
    Quarter,
    Province,
    Deposits_Millions,

    DENSE_RANK() OVER
    (
        PARTITION BY Quarter
        ORDER BY Deposits_Millions DESC
    ) AS Dense_Province_Rank

FROM dbo.PersonalDeposits
WHERE Quarter IN ('2026Q1', '2026Q2')
ORDER BY Quarter, Dense_Province_Rank;

