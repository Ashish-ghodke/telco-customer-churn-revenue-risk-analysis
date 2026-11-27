# Customer Churn Prediction & Revenue Risk Analysis

## Project Overview

This project focuses on analyzing customer churn for a telecommunications company using data analytics, SQL, machine learning, and Power BI.

The objective is to identify customers who are likely to leave, understand the factors contributing to churn, quantify potential revenue loss, and develop a data-driven customer retention strategy.

The project follows an end-to-end analytics workflow, starting with data cleaning and exploratory analysis and progressing through predictive modeling, revenue risk analysis, SQL querying, and interactive dashboard development.

## Business Problem

Customer churn directly affects recurring revenue and long-term business growth.

The company needs to understand:

- How many customers are leaving?
- Which customer groups have higher churn rates?
- What factors are associated with customer churn?
- Which active customers are most likely to churn?
- How much monthly revenue is potentially at risk?
- Which customers should be prioritized for retention campaigns?

## Project Objectives

- Clean and prepare the telecommunications customer dataset.
- Perform exploratory data analysis to identify churn patterns.
- Engineer useful customer-related features.
- Analyze customer churn using advanced SQL queries.
- Segment customers based on tenure, revenue, and contract characteristics.
- Build and evaluate Logistic Regression and Random Forest models.
- Estimate expected monthly revenue at risk.
- Identify the top 100 active customers for a retention campaign.
- Develop an interactive Power BI dashboard.
- Provide actionable business recommendations.

## Dataset Information

**Dataset:** IBM Telco Customer Churn Dataset

**Original Records:** 7,043 customers

**Target Variable:** `Churn Value`

**Customer Identifier:** `CustomerID`

The dataset contains customer demographics, services subscribed to, contract information, payment methods, tenure, monthly charges, total charges, and churn information.

## Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| Python | Data analysis and machine learning |
| Pandas | Data manipulation and cleaning |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Scikit-learn | Machine learning |
| Jupyter Notebook / Google Colab | Development environment |
| MySQL 8.0 | Database management and SQL analysis |
| MySQL Workbench | SQL development |
| Microsoft Power BI | Interactive dashboard development |

## Data Cleaning and Feature Engineering

The original dataset contained 7,043 customer records.

Key preprocessing activities:

- Checked missing values and duplicate customer records.
- Identified 11 missing values in `Total Charges`.
- Confirmed that all 11 records had zero tenure.
- Replaced these missing values with 0.0.
- Validated customer identifiers and data consistency.
- Prepared cleaned datasets for analysis, SQL, and modeling.

### Engineered Features

The following features were created:

- **Tenure Group:** New, Short-Term, Medium-Term, and Long-Term.
- **Monthly Revenue Category:** Low, Medium, and High.
- **Customer Risk Group:** Low Risk, Medium Risk, and High Risk, based on the dataset's Churn Score.
- **Customer Segment:** High-Value At-Risk, High-Value Loyal, New, Long-Term, Low-Revenue, and Other/Mid-Tenure.

## Exploratory Data Analysis

The analysis identified several important churn patterns.

### Overall Churn

| Metric | Value |
|---|---:|
| Total Customers | 7,043 |
| Churned Customers | 1,869 |
| Active Customers | 5,174 |
| Churn Rate | 26.54% |
| Retention Rate | 73.46% |

### Important Findings

- Month-to-month contract customers had a churn rate of 42.71%.
- One-year contract customers had a churn rate of 11.27%.
- Two-year contract customers had a churn rate of 2.83%.
- Electronic check users had a churn rate of 45.29%.
- Senior citizens had a churn rate of 41.68%.
- New customers had a churn rate of 47.44%.
- Customers with high monthly revenue had a churn rate of 35.19%.

Multiple visualizations were created to investigate tenure, monthly charges, contract types, payment methods, customer segments, and correlations.

## Customer Segmentation

Customers were divided into six segments using tenure, monthly charges, and contract characteristics.

| Customer Segment | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| High-Value At-Risk | 2,043 | 1,079 | 52.81% |
| High-Value Loyal | 1,472 | 158 | 10.73% |
| New | 1,356 | 466 | 34.37% |
| Long-Term | 857 | 30 | 3.50% |
| Low-Revenue | 659 | 33 | 5.01% |
| Other/Mid-Tenure | 656 | 103 | 15.70% |

High-Value At-Risk customers represent the most important segment for targeted retention activities.

## SQL Analysis

A MySQL database named `telco_churn_analysis` was created.

The customer dataset and active customer revenue risk data were imported into MySQL.

SQL analysis included:

- Overall churn and retention calculations.
- Churn analysis by contract type and payment method.
- Customer segmentation analysis.
- Revenue associated with churned customers.
- Common Table Expressions (CTEs).
- CASE statements and conditional aggregation.
- Subqueries and filtering with HAVING.
- Window functions and customer ranking.
- Active customer revenue risk analysis.

SQL results were validated against the Python analysis.

## Machine Learning

Two classification models were developed to predict customer churn.

### Models Used

1. Logistic Regression
2. Random Forest Classifier

### Modeling Methodology

- Selected 19 input features: 16 categorical and 3 numerical.
- Excluded customer identifiers and leakage-prone or outcome-related columns.
- Used an 80/20 stratified train-test split.
- Applied One-Hot Encoding to categorical features.
- Used class weighting to address class imbalance.
- Evaluated both models using multiple classification metrics.
- Generated out-of-fold churn probabilities for customer-level risk analysis.

### Model Performance

| Metric | Logistic Regression | Random Forest |
|---|---:|---:|
| Accuracy | 0.74 | 0.79 |
| Precision | 0.51 | 0.64 |
| Recall | 0.78 | 0.52 |
| F1-Score | 0.62 | 0.57 |
| ROC-AUC | 0.85 | 0.83 |

Logistic Regression achieved higher recall and ROC-AUC, making it useful for identifying a larger proportion of customers who may churn.

Random Forest achieved higher accuracy and precision.

Both models were evaluated using confusion matrices and classification metrics. Random Forest feature importance was also extracted.

## Revenue Risk Analysis

Revenue risk was estimated using:

**Expected Monthly Revenue at Risk = Monthly Charges × Predicted Churn Probability**

### Revenue Summary

| Metric | Amount |
|---|---:|
| Total Recorded Monthly Charges | 456,116.60 |
| Active Monthly Recurring Revenue (MRR) | 316,985.75 |
| Revenue Associated with Churned Customers | 139,130.85 |
| Expected Active Revenue at Risk (Logistic Regression) | 109,297.58 |
| Expected Active Revenue at Risk (Random Forest) | 65,691.56 |

The estimates represent potential exposure based on predicted churn probabilities, not guaranteed future losses.

### Risk Reduction Scenarios

| Risk Reduction | Estimated Monthly Revenue Protected |
|---|---:|
| 10% | 10,929.76 |
| 20% | 21,859.52 |
| 30% | 32,789.27 |

## Final Challenge: Top 100 Retention Campaign

The final challenge focused on identifying 100 active customers for a targeted retention campaign.

Customers were ranked using:

**Customer Risk Score = Monthly Charges × Logistic Regression Churn Probability**

The top 100 customers were selected based on their expected monthly revenue risk.

### Campaign Results

| Metric | Targeted Top 100 | Random 100 Benchmark |
|---|---:|---:|
| Expected Monthly Revenue at Risk | 8,419.44 | 2,110.77 |
| Estimated Revenue Protected at 15% Risk Reduction | 1,262.92 | 316.62 |

The targeted campaign identified approximately 3.99 times the expected revenue risk of the random benchmark.

The 15% reduction is a hypothetical relative reduction in predicted churn probability, not a measured campaign outcome.

## Power BI Dashboard

An interactive Power BI dashboard was developed with three pages.

### Page 1: Churn Overview

- Total customers
- Churned customers
- Active customers
- Churn rate
- Retention rate
- Monthly revenue analysis
- Churn by contract and payment method

### Page 2: Customer Risk Analysis

- Customer risk distribution
- Customer segmentation
- Revenue risk analysis
- Contract and tenure-related risk patterns

### Page 3: Predictive Model Insights

- Logistic Regression and Random Forest comparison
- Confusion matrix analysis
- Model performance
- Feature importance
- Top 100 retention campaign analysis

Dashboard filters include contract type, tenure group, payment method, and risk category.

## Key Business Recommendations

1. Prioritize High-Value At-Risk customers for personalized retention campaigns.
2. Encourage month-to-month customers to move toward longer-term contracts.
3. Investigate the high churn rate among electronic check users.
4. Improve onboarding and early engagement for new customers.
5. Offer targeted support and service improvements to customers with high monthly charges.
6. Monitor active customer churn probabilities regularly.
7. Use revenue risk scores to prioritize retention spending.
8. Measure actual campaign performance against the predicted revenue savings.

## Limitations

- Model predictions are estimates and should not be interpreted as guaranteed churn outcomes.
- Predicted probabilities have not been independently calibrated.
- Revenue risk estimates depend on the model's predicted probabilities and recorded monthly charges.
- The 15% retention improvement scenario is hypothetical.
- The analysis is based on the supplied historical dataset and may not represent future customer behavior.

## Project Structure

The project folder contains the following major deliverables:

- `Customer_Churn_Prediction_and_Revenue_Risk_Analysis.ipynb` — Python analysis and modeling notebook.
- `Telco_Customer_Churn_SQL_Ready.csv` — SQL-ready customer dataset.
- `Telco_Active_Customer_Revenue_Risk.csv` — Active customer risk data.
- `Telco_Top_100_Retention_Campaign.csv` — Prioritized retention campaign list.
- `Telco_Random_Forest_Feature_Importance.csv` — Random Forest feature importance.
- `Telco_Customer_Churn_Business_Insights_Report.pdf` — Business insights report.
- `Telco_Customer_Churn_Revenue_Risk_Analysis.pbix` — Power BI dashboard.
- SQL scripts — Database setup, validation, churn analysis, and revenue risk queries.
- `README.md` — Project documentation.

## How to Run the Project

1. Download or clone the project repository.
2. Install the required Python libraries.
3. Open the Jupyter Notebook or upload it to Google Colab.
4. Place the required dataset files in the expected locations or update the file paths.
5. Run the notebook cells in sequence.
6. Set up the MySQL database and execute the SQL scripts in order.
7. Open the Power BI `.pbix` file and update data source paths if necessary.

### Python Dependencies

```bash
pip install pandas numpy matplotlib seaborn scikit-learn openpyxl
```

## Conclusion

This project demonstrates an end-to-end customer churn and revenue risk analysis workflow by combining data cleaning, exploratory data analysis, customer segmentation, SQL, machine learning, and business intelligence.

The results highlight the importance of identifying high-risk customers early, prioritizing customers based on potential revenue exposure, and using data-driven retention strategies to support customer retention and recurring revenue protection.
