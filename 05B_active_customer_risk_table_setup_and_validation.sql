USE telco_churn_analysis;

ALTER TABLE active_customer_risk

ADD COLUMN `Churn Value` TINYINT AFTER CustomerID,

ADD COLUMN Expected_Monthly_Revenue_At_Risk DECIMAL(12,6),

ADD COLUMN RF_Expected_Monthly_Revenue_At_Risk DECIMAL(12,6);

ALTER TABLE active_customer_risk

RENAME COLUMN LR_Churn_Probability
TO LR_OOF_Churn_Probability,

RENAME COLUMN RF_Churn_Probability
TO RF_OOF_Churn_Probability;

DESCRIBE active_customer_risk;

USE telco_churn_analysis;

ALTER TABLE active_customer_risk
ADD COLUMN `Churn Value` TINYINT AFTER CustomerID;

DESCRIBE active_customer_risk;

ALTER TABLE active_customer_risk
ADD COLUMN Expected_Monthly_Revenue_At_Risk DECIMAL(12,6),
ADD COLUMN RF_Expected_Monthly_Revenue_At_Risk DECIMAL(12,6);

DESCRIBE active_customer_risk;

ALTER TABLE active_customer_risk

RENAME COLUMN LR_Churn_Probability
TO LR_OOF_Churn_Probability,

RENAME COLUMN RF_Churn_Probability
TO RF_OOF_Churn_Probability;


DESCRIBE active_customer_risk;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    SUM(`Churn Value`) AS churned_customers,
    SUM(CASE WHEN `Churn Value` = 0 THEN 1 ELSE 0 END)
        AS active_customers
FROM active_customer_risk;


-- Checkpoint 5.8: Validate Model Probabilities and Revenue Risk

SELECT

    COUNT(*) AS total_customers,

    SUM(
        CASE
            WHEN LR_OOF_Churn_Probability IS NULL
              OR RF_OOF_Churn_Probability IS NULL
              OR Expected_Monthly_Revenue_At_Risk IS NULL
              OR RF_Expected_Monthly_Revenue_At_Risk IS NULL
            THEN 1
            ELSE 0
        END
    ) AS missing_values,

    SUM(
        CASE
            WHEN LR_OOF_Churn_Probability NOT BETWEEN 0 AND 1
              OR RF_OOF_Churn_Probability NOT BETWEEN 0 AND 1
            THEN 1
            ELSE 0
        END
    ) AS invalid_probabilities,

    ROUND(
        SUM(Expected_Monthly_Revenue_At_Risk),
        2
    ) AS LR_expected_monthly_revenue_risk,

    ROUND(
        SUM(RF_Expected_Monthly_Revenue_At_Risk),
        2
    ) AS RF_expected_monthly_revenue_risk,

    ROUND(
        SUM(`Monthly Charges` * LR_OOF_Churn_Probability),
        2
    ) AS LR_recalculated_revenue_risk,

    ROUND(
        SUM(`Monthly Charges` * RF_OOF_Churn_Probability),
        2
    ) AS RF_recalculated_revenue_risk

FROM active_customer_risk;