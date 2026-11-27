-- Customer Churn Prediction & Revenue Risk Analysis
-- Section 5: Revenue Risk Analysis

USE telco_churn_analysis;

-- Checkpoint 5.1: Active MRR

SELECT
    COUNT(*) AS active_customers,

    ROUND(
        SUM(`Monthly Charges`),
        2
    ) AS active_monthly_recurring_revenue

FROM customers

WHERE `Churn Value` = 0;


-- Checkpoint 5.2: Historical Monthly Charges Associated With Churned Customers

SELECT
    COUNT(*) AS churned_customers,

    ROUND(
        SUM(`Monthly Charges`),
        2
    ) AS historical_monthly_charges_of_churned_customers

FROM customers

WHERE `Churn Value` = 1;


-- Checkpoint 5.3: Revenue Distribution by Contract

SELECT
    Contract,

    COUNT(*) AS total_customers,

    ROUND(
        SUM(`Monthly Charges`),
        2
    ) AS total_monthly_charges,

    ROUND(
        SUM(
            CASE
                WHEN `Churn Value` = 0
                THEN `Monthly Charges`
                ELSE 0
            END
        ),
        2
    ) AS active_mrr,

    ROUND(
        SUM(
            CASE
                WHEN `Churn Value` = 1
                THEN `Monthly Charges`
                ELSE 0
            END
        ),
        2
    ) AS historical_churned_monthly_charges

FROM customers

GROUP BY Contract

ORDER BY active_mrr DESC;

-- Checkpoint 5.4: Revenue Reconciliation

SELECT

    ROUND(
        SUM(`Monthly Charges`),
        2
    ) AS total_recorded_monthly_charges,

    ROUND(
        SUM(
            CASE
                WHEN `Churn Value` = 0
                THEN `Monthly Charges`
                ELSE 0
            END
        ),
        2
    ) AS active_mrr,

    ROUND(
        SUM(
            CASE
                WHEN `Churn Value` = 1
                THEN `Monthly Charges`
                ELSE 0
            END
        ),
        2
    ) AS historical_churned_monthly_charges,

    ROUND(
        SUM(`Monthly Charges`)
        -
        SUM(
            CASE
                WHEN `Churn Value` = 0
                THEN `Monthly Charges`
                ELSE 0
            END
        )
        -
        SUM(
            CASE
                WHEN `Churn Value` = 1
                THEN `Monthly Charges`
                ELSE 0
            END
        ),
        2
    ) AS reconciliation_difference

FROM customers;

-- Checkpoint 5.9: Expected Revenue Risk by Contract

SELECT

    Contract,

    COUNT(*) AS active_customers,

    ROUND(
        AVG(LR_OOF_Churn_Probability) * 100,
        2
    ) AS average_churn_probability_percentage,

    ROUND(
        SUM(`Monthly Charges`),
        2
    ) AS active_mrr,

    ROUND(
        SUM(Expected_Monthly_Revenue_At_Risk),
        2
    ) AS expected_monthly_revenue_risk,

    ROUND(
        SUM(Expected_Monthly_Revenue_At_Risk) * 100 /
        (SELECT SUM(Expected_Monthly_Revenue_At_Risk)
         FROM active_customer_risk),
        2
    ) AS percentage_of_total_revenue_risk

FROM active_customer_risk

GROUP BY Contract

ORDER BY expected_monthly_revenue_risk DESC;

-- Checkpoint 5.10: Top 20 Active Customers by Expected Revenue Risk

SELECT

    CustomerID,

    Contract,

    `Payment Method`,

    `Tenure Months`,

    ROUND(`Monthly Charges`, 2) AS monthly_charges,

    ROUND(
        LR_OOF_Churn_Probability * 100,
        2
    ) AS churn_probability_percentage,

    ROUND(
        Expected_Monthly_Revenue_At_Risk,
        2
    ) AS expected_monthly_revenue_risk

FROM active_customer_risk

ORDER BY Expected_Monthly_Revenue_At_Risk DESC

LIMIT 20;


-- Checkpoint 5.11: Expected Revenue Risk by Customer Segment

SELECT

    c.`Customer Segment`,

    COUNT(*) AS active_customers,

    ROUND(
        AVG(r.LR_OOF_Churn_Probability) * 100,
        2
    ) AS average_churn_probability_percentage,

    ROUND(
        AVG(r.`Monthly Charges`),
        2
    ) AS average_monthly_charges,

    ROUND(
        SUM(r.Expected_Monthly_Revenue_At_Risk),
        2
    ) AS expected_monthly_revenue_risk

FROM active_customer_risk r

INNER JOIN customers c
    ON r.CustomerID = c.CustomerID

GROUP BY c.`Customer Segment`

ORDER BY expected_monthly_revenue_risk DESC;

-- Checkpoint 5.12: Revenue Protection Scenario Analysis

SELECT

    '10% Risk Reduction' AS scenario,

    ROUND(
        SUM(Expected_Monthly_Revenue_At_Risk) * 0.10,
        2
    ) AS estimated_monthly_revenue_protected,

    ROUND(
        SUM(Expected_Monthly_Revenue_At_Risk) * 0.90,
        2
    ) AS remaining_monthly_revenue_risk

FROM active_customer_risk

UNION ALL

SELECT

    '20% Risk Reduction',

    ROUND(
        SUM(Expected_Monthly_Revenue_At_Risk) * 0.20,
        2
    ),

    ROUND(
        SUM(Expected_Monthly_Revenue_At_Risk) * 0.80,
        2
    )

FROM active_customer_risk

UNION ALL

SELECT

    '30% Risk Reduction',

    ROUND(
        SUM(Expected_Monthly_Revenue_At_Risk) * 0.30,
        2
    ),

    ROUND(
        SUM(Expected_Monthly_Revenue_At_Risk) * 0.70,
        2
    )

FROM active_customer_risk;

-- Checkpoint 5.13: Final Revenue Risk Validation
-- Checkpoint 5.13: Final Revenue Risk Validation

SELECT
    COUNT(*) AS risk_table_rows,
    COUNT(DISTINCT r.CustomerID) AS unique_customers,

    SUM(r.`Churn Value`) AS churned_customers_in_risk_table,

    SUM(
        CASE
            WHEN r.`Churn Value` = 0 THEN 1
            ELSE 0
        END
    ) AS active_customers,

    SUM(
        CASE
            WHEN r.LR_OOF_Churn_Probability < 0
              OR r.LR_OOF_Churn_Probability > 1
              OR r.RF_OOF_Churn_Probability < 0
              OR r.RF_OOF_Churn_Probability > 1
            THEN 1
            ELSE 0
        END
    ) AS invalid_probabilities,

    SUM(
        CASE
            WHEN c.CustomerID IS NULL THEN 1
            ELSE 0
        END
    ) AS unmatched_customer_ids,

    ROUND(
        SUM(r.Expected_Monthly_Revenue_At_Risk), 2
    ) AS total_expected_monthly_revenue_risk

FROM active_customer_risk r

LEFT JOIN customers c
    ON r.CustomerID = c.CustomerID;