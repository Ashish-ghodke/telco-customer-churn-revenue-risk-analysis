USE telco_churn_analysis;

-- Checkpoint 4.1: Churn Analysis by Tenure Classification

SELECT

    CASE
        WHEN `Tenure Months` <= 12
            THEN 'New Customer'

        WHEN `Tenure Months` <= 48
            THEN 'Medium-Term Customer'

        ELSE 'Long-Term Customer'
    END AS tenure_category,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN `Churn Value` = 1 THEN 1
        ELSE 0
    END) AS churned_customers,

    SUM(CASE
        WHEN `Churn Value` = 0 THEN 1
        ELSE 0
    END) AS active_customers,

    ROUND(
        SUM(CASE
            WHEN `Churn Value` = 1 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS churn_rate_percentage

FROM customers

GROUP BY tenure_category

ORDER BY churn_rate_percentage DESC;

-- Checkpoint 4.2: CTE-based Customer Segment Analysis

WITH segment_analysis AS (

    SELECT
        `Customer Segment` AS customer_segment,

        COUNT(*) AS total_customers,

        SUM(CASE
            WHEN `Churn Value` = 1 THEN 1
            ELSE 0
        END) AS churned_customers,

        ROUND(AVG(`Monthly Charges`), 2)
            AS average_monthly_charges,

        ROUND(
            SUM(CASE
                WHEN `Churn Value` = 1 THEN 1
                ELSE 0
            END) * 100.0 / COUNT(*), 2
        ) AS churn_rate_percentage

    FROM customers

    GROUP BY `Customer Segment`
)

SELECT
    customer_segment,
    total_customers,
    churned_customers,
    average_monthly_charges,
    churn_rate_percentage

FROM segment_analysis

WHERE churned_customers > 100

ORDER BY churn_rate_percentage DESC;

-- Checkpoint 4.3: Identify High-Churn Customer Groups Using HAVING

SELECT

    Contract,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN `Churn Value` = 1 THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE
            WHEN `Churn Value` = 1 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS churn_rate_percentage

FROM customers

GROUP BY Contract

HAVING
    COUNT(*) >= 500
    AND
    SUM(CASE
        WHEN `Churn Value` = 1 THEN 1
        ELSE 0
    END) * 100.0 / COUNT(*) > 25

ORDER BY churn_rate_percentage DESC;

-- Checkpoint 4.4: Customers Paying Above-Average Monthly Charges

SELECT
    CustomerID,
    Contract,
    `Monthly Charges`,
    `Churn Label`,
    `Churn Value`

FROM customers

WHERE `Monthly Charges` > (
    SELECT AVG(`Monthly Charges`)
    FROM customers
)

ORDER BY `Monthly Charges` DESC;

-- Summary: Above-Average Monthly Charge Customers

SELECT

    COUNT(*) AS above_average_customers,

    SUM(CASE
        WHEN `Churn Value` = 1 THEN 1
        ELSE 0
    END) AS churned_customers,

    SUM(CASE
        WHEN `Churn Value` = 0 THEN 1
        ELSE 0
    END) AS active_customers,

    ROUND(AVG(`Monthly Charges`), 2)
        AS average_monthly_charges,

    ROUND(
        SUM(CASE
            WHEN `Churn Value` = 1 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS churn_rate_percentage

FROM customers

WHERE `Monthly Charges` > (
    SELECT AVG(`Monthly Charges`)
    FROM customers
);

-- Checkpoint 4.5: Rank Customers by Monthly Charges Within Each Contract

WITH customer_ranking AS (

    SELECT
        CustomerID,
        Contract,
        `Monthly Charges`,
        `Churn Label`,

        RANK() OVER (
            PARTITION BY Contract
            ORDER BY `Monthly Charges` DESC
        ) AS charge_rank

    FROM customers

)

SELECT
    CustomerID,
    Contract,
    `Monthly Charges`,
    `Churn Label`,
    charge_rank

FROM customer_ranking

WHERE charge_rank <= 3

ORDER BY Contract, charge_rank;

