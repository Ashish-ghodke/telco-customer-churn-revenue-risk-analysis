CREATE DATABASE IF NOT EXISTS telco_churn_analysis;

USE telco_churn_analysis;

CREATE TABLE IF NOT EXISTS customers (
    CustomerID VARCHAR(20) PRIMARY KEY,
    Gender VARCHAR(10),
    `Senior Citizen` VARCHAR(5),
    Partner VARCHAR(5),
    Dependents VARCHAR(5),
    `Tenure Months` INT,
    `Phone Service` VARCHAR(5),
    `Multiple Lines` VARCHAR(30),
    `Internet Service` VARCHAR(20),
    `Online Security` VARCHAR(30),
    `Online Backup` VARCHAR(30),
    `Device Protection` VARCHAR(30),
    `Tech Support` VARCHAR(30),
    `Streaming TV` VARCHAR(30),
    `Streaming Movies` VARCHAR(30),
    Contract VARCHAR(30),
    `Paperless Billing` VARCHAR(5),
    `Payment Method` VARCHAR(40),
    `Monthly Charges` DECIMAL(10,2),
    `Total Charges` DECIMAL(12,2),
    `Churn Label` VARCHAR(5),
    `Churn Value` TINYINT,
    `Tenure Group` VARCHAR(20),
    `Monthly Revenue Category` VARCHAR(15),
    `Customer Risk Group` VARCHAR(15),
    `Customer Segment` VARCHAR(30)
);

SHOW TABLES;

DESCRIBE customers;

USE telco_churn_analysis;

SHOW TABLES;
DESCRIBE customers;

SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'telco_churn_analysis'
AND TABLE_NAME = 'customers';

