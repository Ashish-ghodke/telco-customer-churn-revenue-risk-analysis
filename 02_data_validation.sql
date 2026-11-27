SELECT COUNT(*) AS total_customers
FROM customers;

SELECT
    `Churn Label`,
    COUNT(*) AS customer_count
FROM customers
GROUP BY `Churn Label`;

SELECT COUNT(*) AS duplicate_customer_ids
FROM (
    SELECT CustomerID
    FROM customers
    GROUP BY CustomerID
    HAVING COUNT(*) > 1
) AS duplicates;

SELECT
    SUM(CustomerID IS NULL) AS missing_customer_ids,
    SUM(`Monthly Charges` IS NULL) AS missing_monthly_charges,
    SUM(`Total Charges` IS NULL) AS missing_total_charges,
    SUM(`Churn Label` IS NULL) AS missing_churn_labels,
    SUM(`Customer Segment` IS NULL) AS missing_customer_segments
FROM customers;

SELECT
    `Customer Segment`,
    COUNT(*) AS total_customers
FROM customers
GROUP BY `Customer Segment`
ORDER BY total_customers DESC;

SELECT
    MIN(`Tenure Months`) AS minimum_tenure,
    MAX(`Tenure Months`) AS maximum_tenure,
    MIN(`Monthly Charges`) AS minimum_monthly_charges,
    MAX(`Monthly Charges`) AS maximum_monthly_charges,
    MIN(`Total Charges`) AS minimum_total_charges
FROM customers;