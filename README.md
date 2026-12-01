# **Credit Card Fraud Analysis**


## **Project Overview**


This end-to-end data analytics project analyzes credit card transactions to identify fraudulent transaction patterns, evaluate fraud rates, and generate actionable business insights using Python, PostgreSQL, and Power BI.


## **Business Objectives**


* Analyze genuine and fraudulent transactions.
* Identify transaction amount ranges associated with higher fraud rates.
* Analyze fraud distribution across elapsed-time intervals.
* Compare transaction characteristics between genuine and fraudulent transactions.
* Develop an interactive Power BI dashboard for fraud analysis.


## **Tools \& Technologies**


* Python: Pandas, NumPy, Matplotlib
* SQL: PostgreSQL, pgAdmin 4
* Data Visualization: Microsoft Power BI
* Development Environment: Jupyter Notebook


## **Dataset Description**



* Source: Kaggle Credit Card Fraud Detection Dataset
* Original Records: 284,807
* Duplicate Records Removed: 1,081
* Cleaned Records: 283,726
* Total Columns: 31
* Missing Values: 0
* Class 0: Genuine Transaction
* Class 1: Fraudulent Transaction


## **Project Workflow**


1\. Data collection and understanding

2\. Data cleaning and preprocessing using Python

3\. Exploratory Data Analysis (EDA)

4\. SQL-based transaction analysis

5\. Data transformation and DAX calculations

6\. Interactive Power BI dashboard development

7\. Business insights and recommendations


## **Key Performance Indicators**


| KPI | Result |
| --- | --- |
| Total Transactions | 283,726 |
| Genuine Transactions | 283,253 |
| Fraudulent Transactions | 473 |
| Overall Fraud Rate | 0.17% |
| Average Fraudulent Transaction Amount | 123.87 |
| Average Genuine Transaction Amount | 88.41 |


## **Key Business Insights**


* Fraudulent transactions represent approximately 0.17% of all transactions.
* Transactions above 500 recorded the highest fraud rate of 0.37%.
* Transactions below 100 recorded the highest fraud count of 348.
* The first six elapsed hours recorded the highest fraud rate of approximately 0.45%.
* Fraudulent transactions had an average transaction amount approximately 40% higher than genuine transactions.
* Several anonymized transaction features showed differences between genuine and fraudulent transactions.


## **Business Recommendations**


* Prioritize additional monitoring of high-value transactions.
* Monitor low-value transactions because they account for a significant number of fraud cases.
* Investigate anonymized transaction features associated with fraudulent activity.
* Validate potential fraud alert rules using additional transaction data before implementation.


## **Project Limitations**


* The dataset is highly imbalanced.
* Transaction features V1–V28 are anonymized using PCA.
* The Time column represents elapsed seconds, not actual clock time.
* This project focuses on historical descriptive analysis rather than machine learning or real-time fraud detection.


## **Dashboard Preview**

![Credit Card Fraud Analysis Dashboard](05_Screenshots/Fraud_Analysis_Dashboard.png)

## Download Power BI Dashboard

[Download Power BI File (.pbix)](https://drive.google.com/file/d/1CxlQ9qoXOorh4NfRYi88rGq7fEJPPiwE/view?usp=sharing)


## **Conclusion**


This project demonstrates practical skills in data cleaning, exploratory data analysis, SQL querying, DAX calculations, interactive dashboard development, and business insight generation.

The analysis provides a foundation for understanding fraudulent transaction patterns and supporting data-driven fraud monitoring decisions.

