-- Canadian Banking Analytics
-- Long-term growth and historical balances.

USE Canadian_Banking_Analytics;
GO

-- Compare project start and end quarters
WITH FirstQuarter AS
(
    SELECT
        Province,
        Deposits_Millions,
        Quarter
    FROM dbo.PersonalDeposits
    WHERE Quarter = '1981Q4'
),
LatestQuarter AS
(
    SELECT
        Province,
        Deposits_Millions,
        Quarter
    FROM dbo.PersonalDeposits
    WHERE Quarter = '2026Q2'
)
SELECT
    f.Province,
    f.Deposits_Millions AS Deposits_1981,
    l.Deposits_Millions AS Deposits_2026,

    l.Deposits_Millions - f.Deposits_Millions
        AS Absolute_Change,

    ROUND(
        (l.Deposits_Millions - f.Deposits_Millions)
        * 100.0 / f.Deposits_Millions,
        2
    ) AS Percentage_Change

FROM FirstQuarter AS f
INNER JOIN LatestQuarter AS l
    ON f.Province = l.Province
ORDER BY Percentage_Change DESC;

-- Historical provincial summary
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

FROM ProvincialSummary
ORDER BY Latest_Deposits DESC;

-- Highest and lowest reported balances
WITH RankedBalances AS
(
    SELECT
        Province,
        Quarter,
        Deposits_Millions,

        ROW_NUMBER() OVER
        (
            PARTITION BY Province
            ORDER BY Deposits_Millions DESC, Quarter DESC
        ) AS Highest_Rank,

        ROW_NUMBER() OVER
        (
            PARTITION BY Province
            ORDER BY Deposits_Millions ASC, Quarter ASC
        ) AS Lowest_Rank

    FROM dbo.PersonalDeposits
)
SELECT
    Province,
    Quarter,
    Deposits_Millions,
    CASE
        WHEN Highest_Rank = 1 THEN 'Highest Balance'
        WHEN Lowest_Rank = 1 THEN 'Lowest Balance'
    END AS Balance_Type
FROM RankedBalances
WHERE Highest_Rank = 1
   OR Lowest_Rank = 1
ORDER BY Province, Deposits_Millions DESC;

