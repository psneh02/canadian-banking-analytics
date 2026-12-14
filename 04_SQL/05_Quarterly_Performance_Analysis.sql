-- Canadian Banking Analytics
-- Quarterly and annual changes.

USE Canadian_Banking_Analytics;
GO

-- Year-over-year comparison
SELECT
    current_year.Province,
    previous_year.Deposits_Millions AS Deposits_2025,
    current_year.Deposits_Millions AS Deposits_2026,

    current_year.Deposits_Millions
        - previous_year.Deposits_Millions AS Absolute_Change,

    ROUND(
        (
            current_year.Deposits_Millions
            - previous_year.Deposits_Millions
        ) * 100.0
        / previous_year.Deposits_Millions,
        2
    ) AS YoY_Growth_Percent

FROM dbo.PersonalDeposits AS current_year

INNER JOIN dbo.PersonalDeposits AS previous_year
    ON current_year.Province = previous_year.Province

WHERE current_year.Quarter = '2026Q2'
AND previous_year.Quarter = '2025Q2'

ORDER BY YoY_Growth_Percent DESC;

-- Recent quarter-over-quarter changes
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
        (
            Deposits_Millions - Previous_Quarter_Deposits
        ) * 100.0 / Previous_Quarter_Deposits,
        2
    ) AS QoQ_Growth_Percent

FROM QuarterlyChanges
WHERE Quarter >= '2026Q1'
ORDER BY Province, Quarter;

-- Historical quarterly changes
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
),
GrowthAnalysis AS
(
    SELECT
        Province,
        Quarter,
        Deposits_Millions,
        Previous_Quarter_Deposits,

        Deposits_Millions - Previous_Quarter_Deposits
            AS Absolute_Change,

        ROUND(
            (
                Deposits_Millions - Previous_Quarter_Deposits
            ) * 100.0 / NULLIF(Previous_Quarter_Deposits, 0),
            2
        ) AS Growth_Percent

    FROM QuarterlyChanges
)
SELECT *
FROM GrowthAnalysis
WHERE Previous_Quarter_Deposits IS NOT NULL
ORDER BY Absolute_Change DESC;

-- Largest changes by province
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
),
GrowthAnalysis AS
(
    SELECT
        Province,
        Quarter,

        Deposits_Millions - Previous_Quarter_Deposits
            AS Absolute_Change,

        ROUND(
            (Deposits_Millions - Previous_Quarter_Deposits)
            * 100.0 / NULLIF(Previous_Quarter_Deposits, 0),
            2
        ) AS Growth_Percent

    FROM QuarterlyChanges
)
SELECT
    Province,
    MAX(Absolute_Change) AS Largest_Quarterly_Increase,
    MIN(Absolute_Change) AS Largest_Quarterly_Decrease
FROM GrowthAnalysis
WHERE Absolute_Change IS NOT NULL
GROUP BY Province
ORDER BY Province;

-- Identify quarters with largest changes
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
),
GrowthAnalysis AS
(
    SELECT
        Province,
        Quarter,
        Previous_Quarter_Deposits,
        Deposits_Millions,
        Deposits_Millions - Previous_Quarter_Deposits
            AS Absolute_Change
    FROM QuarterlyChanges
),
RankedChanges AS
(
    SELECT
        *,
        ROW_NUMBER() OVER
        (
            PARTITION BY Province
            ORDER BY Absolute_Change DESC
        ) AS Increase_Rank,
        ROW_NUMBER() OVER
        (
            PARTITION BY Province
            ORDER BY Absolute_Change ASC
        ) AS Decrease_Rank
    FROM GrowthAnalysis
    WHERE Previous_Quarter_Deposits IS NOT NULL
)
SELECT
    Province,
    Quarter,
    Previous_Quarter_Deposits,
    Deposits_Millions,
    Absolute_Change,
    CASE
        WHEN Increase_Rank = 1 THEN 'Largest Increase'
        WHEN Decrease_Rank = 1 THEN 'Largest Decrease'
    END AS Movement_Type
FROM RankedChanges
WHERE Increase_Rank = 1
   OR Decrease_Rank = 1
ORDER BY Province, Absolute_Change DESC;

-- Largest changes with growth percentages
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
),
GrowthAnalysis AS
(
    SELECT
        Province,
        Quarter,
        Previous_Quarter_Deposits,
        Deposits_Millions,
        Deposits_Millions - Previous_Quarter_Deposits
            AS Absolute_Change,
        ROUND(
            (Deposits_Millions - Previous_Quarter_Deposits)
            * 100.0 / NULLIF(Previous_Quarter_Deposits, 0),
            2
        ) AS Growth_Percent
    FROM QuarterlyChanges
),
RankedChanges AS
(
    SELECT
        *,
        ROW_NUMBER() OVER
        (
            PARTITION BY Province
            ORDER BY Absolute_Change DESC
        ) AS Increase_Rank,
        ROW_NUMBER() OVER
        (
            PARTITION BY Province
            ORDER BY Absolute_Change ASC
        ) AS Decrease_Rank
    FROM GrowthAnalysis
    WHERE Previous_Quarter_Deposits IS NOT NULL
)
SELECT
    Province,
    Quarter,
    Absolute_Change,
    Growth_Percent,
    CASE
        WHEN Increase_Rank = 1 THEN 'Largest Increase'
        WHEN Decrease_Rank = 1 THEN 'Largest Decrease'
    END AS Movement_Type
FROM RankedChanges
WHERE Increase_Rank = 1
   OR Decrease_Rank = 1
ORDER BY Province, Absolute_Change DESC;

