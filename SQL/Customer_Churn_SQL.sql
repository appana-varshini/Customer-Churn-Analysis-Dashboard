CREATE DATABASE CustomerChurnDB;
GO

USE CustomerChurnDB;
GO

SELECT COUNT(*) AS TotalCustomers
FROM CustomerChurn;

SELECT
    Churn,
    COUNT(*) AS TotalCustomers
FROM CustomerChurn
GROUP BY Churn;

SELECT
    COUNT(*) AS NullTotalCharges
FROM CustomerChurn
WHERE TotalCharges IS NULL;

--Analysis

SELECT
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS ChurnedCustomers,
    SUM(CASE WHEN Churn = 0 THEN 1 ELSE 0 END) AS ActiveCustomers
FROM CustomerChurn;

SELECT
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS ChurnedCustomers,
    ROUND(
        CAST(SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS FLOAT)
        * 100 / COUNT(*),
        2
    ) AS ChurnRate
FROM CustomerChurn;

SELECT
    Contract,
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS ChurnedCustomers,
    ROUND(
        CAST(SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS FLOAT)
        * 100 / COUNT(*),
        2
    ) AS ChurnRate
FROM CustomerChurn
GROUP BY Contract
ORDER BY ChurnRate DESC;

SELECT
    InternetService,
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS ChurnedCustomers,
    ROUND(
        CAST(SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS FLOAT)
        * 100 / COUNT(*),
        2
    ) AS ChurnRate
FROM CustomerChurn
GROUP BY InternetService
ORDER BY ChurnRate DESC;

SELECT
    PaymentMethod,
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS ChurnedCustomers,
    ROUND(
        CAST(SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS FLOAT)
        * 100 / COUNT(*),
        2
    ) AS ChurnRate
FROM CustomerChurn
GROUP BY PaymentMethod
ORDER BY ChurnRate DESC;

SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49+ Months'
    END AS TenureGroup,
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS ChurnedCustomers,
    ROUND(
        CAST(SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS FLOAT)
        * 100.0 / COUNT(*),
        2
    ) AS ChurnRate
FROM CustomerChurn
GROUP BY
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49+ Months'
    END
ORDER BY
    MIN(
        CASE
            WHEN tenure <= 12 THEN 1
            WHEN tenure <= 24 THEN 2
            WHEN tenure <= 48 THEN 3
            ELSE 4
        END
    );

SELECT
    TechSupport,
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS ChurnedCustomers,
    ROUND(
        CAST(SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS FLOAT)
        * 100.0 / COUNT(*),
        2
    ) AS ChurnRate
FROM CustomerChurn
GROUP BY TechSupport
ORDER BY ChurnRate DESC;

SELECT
    CASE
        WHEN MonthlyCharges < 30 THEN 'Under $30'
        WHEN MonthlyCharges < 60 THEN '$30-$60'
        WHEN MonthlyCharges < 90 THEN '$60-$90'
        ELSE '$90+'
    END AS MonthlyChargeGroup,
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS ChurnedCustomers,
    ROUND(
        CAST(SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS FLOAT)
        * 100.0 / COUNT(*),
        2
    ) AS ChurnRate
FROM CustomerChurn
GROUP BY
    CASE
        WHEN MonthlyCharges < 30 THEN 'Under $30'
        WHEN MonthlyCharges < 60 THEN '$30-$60'
        WHEN MonthlyCharges < 90 THEN '$60-$90'
        ELSE '$90+'
    END
ORDER BY
    MIN(
        CASE
            WHEN MonthlyCharges < 30 THEN 1
            WHEN MonthlyCharges < 60 THEN 2
            WHEN MonthlyCharges < 90 THEN 3
            ELSE 4
        END
    );