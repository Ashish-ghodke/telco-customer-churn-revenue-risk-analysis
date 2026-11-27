USE telco_churn_analysis;

SELECT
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
    ) AS churn_rate_percentage,

    ROUND(
        SUM(CASE
            WHEN `Churn Value` = 0 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS retention_rate_percentage,

    ROUND(AVG(`Monthly Charges`), 2) AS average_monthly_charges,

    ROUND(SUM(`Monthly Charges`), 2) AS total_recorded_monthly_charges

FROM customers;

-- Checkpoint 3.2: Churn Analysis by Contract Type

SELECT
    Contract,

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
    ) AS churn_rate_percentage,

    ROUND(AVG(`Monthly Charges`), 2) AS average_monthly_charges

FROM customers

GROUP BY Contract

ORDER BY churn_rate_percentage DESC;

-- Checkpoint 3.3: Churn Analysis by Payment Method

SELECT
    `Payment Method`,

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
    ) AS churn_rate_percentage,

    ROUND(AVG(`Monthly Charges`), 2) AS average_monthly_charges

FROM customers

GROUP BY `Payment Method`

ORDER BY churn_rate_percentage DESC;

-- Checkpoint 3.4: Customer Segment Analysis

SELECT
    `Customer Segment`,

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
    ) AS churn_rate_percentage,

    ROUND(AVG(`Monthly Charges`), 2) AS average_monthly_charges,

    ROUND(SUM(`Monthly Charges`), 2) AS total_monthly_charges

FROM customers

GROUP BY `Customer Segment`

ORDER BY churn_rate_percentage DESC;

-- Checkpoint 3.5: Revenue Associated with Churned Customers

SELECT

    ROUND(SUM(`Monthly Charges`), 2)
        AS total_recorded_monthly_charges,

    ROUND(SUM(
        CASE
            WHEN `Churn Value` = 0
            THEN `Monthly Charges`
            ELSE 0
        END
    ), 2) AS active_monthly_recurring_revenue,

    ROUND(SUM(
        CASE
            WHEN `Churn Value` = 1
            THEN `Monthly Charges`
            ELSE 0
        END
    ), 2) AS monthly_revenue_associated_with_churned,

    ROUND(
        SUM(
            CASE
                WHEN `Churn Value` = 1
                THEN `Monthly Charges`
                ELSE 0
            END
        ) * 100.0 / SUM(`Monthly Charges`), 2
    ) AS churned_revenue_percentage

FROM customers;