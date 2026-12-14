-- Canadian Banking Analytics

-- Create database
IF DB_ID(N'Canadian_Banking_Analytics') IS NULL
    EXEC(N'CREATE DATABASE Canadian_Banking_Analytics');
GO

USE Canadian_Banking_Analytics;
GO

-- Create final table
IF OBJECT_ID(N'dbo.PersonalDeposits', N'U') IS NULL
CREATE TABLE dbo.PersonalDeposits
(
    Quarter VARCHAR(6) NOT NULL,
    Province VARCHAR(50) NOT NULL,
    Deposits_Millions BIGINT NOT NULL,

    CONSTRAINT PK_PersonalDeposits
        PRIMARY KEY (Quarter, Province)
);
GO

-- Confirm final table exists
SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME = 'PersonalDeposits';

