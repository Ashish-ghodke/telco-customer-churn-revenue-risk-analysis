SELECT DATABASE();
USE telco_churn_analysis;

CREATE TABLE active_customer_risk (
    CustomerID VARCHAR(20) PRIMARY KEY,
    `Monthly Charges` DECIMAL(10,2),
    `Total Charges` DECIMAL(12,2),
    `Tenure Months` INT,
    Contract VARCHAR(30),
    `Payment Method` VARCHAR(40),
    LR_Churn_Probability DECIMAL(8,6),
    RF_Churn_Probability DECIMAL(8,6)
);
DESCRIBE active_customer_risk;