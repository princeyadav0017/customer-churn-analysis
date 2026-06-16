
SELECT
    Contract,
    Churn,
    COUNT(*) AS Customer_Count
FROM churn
GROUP BY Contract, Churn
ORDER BY Contract, Churn;


SELECT
    InternetService,
    Churn,
    COUNT(*) AS Customer_Count
FROM churn
GROUP BY InternetService, Churn
ORDER BY InternetService, Churn;


SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49+ Months'
    END AS Tenure_Group,
    Churn,
    COUNT(*) AS Customer_Count
FROM churn
GROUP BY Tenure_Group, Churn
ORDER BY Tenure_Group;


SELECT
    Churn,
    ROUND(AVG(MonthlyCharges),2) AS Avg_Monthly_Charges
FROM churn
GROUP BY Churn;


SELECT
    PaymentMethod,
    Churn,
    COUNT(*) AS Customer_Count
FROM churn
GROUP BY PaymentMethod, Churn
ORDER BY Customer_Count DESC;
