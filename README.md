# 💳 Banking Fraud & Transaction Analytics Dashboard

> End-to-End Banking Analytics & Fraud Detection Project using PostgreSQL, SQL, Power BI, DAX, and Excel

---

## Project Overview

The Banking Fraud & Transaction Analytics Dashboard is an end-to-end data analytics project designed to analyze customer transactions, account activity, branch performance, and fraud detection patterns.

The project leverages PostgreSQL, SQL, Power BI, DAX, and Excel to transform raw banking data into actionable business insights. The solution enables stakeholders to monitor operational performance, identify fraud risks, understand customer behavior, and support data-driven decision-making.

---

## Project Objectives

- Analyze transaction activity across customers and branches.
- Monitor account performance and customer engagement.
- Identify fraudulent transactions and risk patterns.
- Evaluate branch-level operational performance.
- Understand customer demographics and income segmentation.
- Develop interactive dashboards for business intelligence reporting.

---

## Business Problem Statement

Banks process thousands of transactions daily across multiple branches, customer accounts, and payment channels. Without a centralized analytics solution, organizations face challenges in:

- Detecting suspicious transaction patterns.
- Monitoring fraud risks effectively.
- Understanding customer behavior.
- Evaluating branch performance.
- Tracking transaction trends.
- Supporting strategic decision-making.

This project addresses these challenges by building an analytics solution that provides visibility into banking operations, transaction activity, customer segmentation, and fraud detection metrics.

---

## Dataset Information

The project uses a custom-designed banking dataset modeled using a Star Schema architecture.

### Dataset Summary

| Table | Description | Records |
|---------|-------------|---------:|
| Transactions | Banking transaction records | 5,000 |
| Customers | Customer information | 500 |
| Accounts | Account information | 700 |
| Branches | Branch details | 20 |
| Date Table | Calendar dimension | 365 |

### Dataset Includes

- Customer Information
- Account Information
- Branch Details
- Transaction Records
- Fraud Indicators
- Date Dimension

---

## Data Model Design

A Star Schema model was implemented to improve analytical performance and reporting efficiency.

### Fact Table

- Transactions

### Dimension Tables

- Customers
- Accounts
- Branches
- Date Table

### Relationships

| Relationship | Cardinality |
|-------------|-------------|
| Customers → Transactions | 1:M |
| Accounts → Transactions | 1:M |
| Branches → Transactions | 1:M |
| Date Table → Transactions | 1:M |

---

## Tools & Technologies Used

| Category | Technology |
|------------|------------|
| Data Preparation | Microsoft Excel |
| Database Management | PostgreSQL |
| Querying | SQL |
| Data Modeling | Power BI |
| KPI Development | DAX |
| Dashboard Development | Power BI |
| Version Control | GitHub |

---

## Project Workflow / Methodology

### 1. Dataset Design & Generation

- Designed banking transaction dataset.
- Created fraud analytics use cases.
- Structured data using Star Schema principles.

### 2. Data Cleaning & Validation

- Verified data consistency.
- Checked relationships across datasets.
- Validated transaction records.

### 3. Database Development

- Imported datasets into PostgreSQL.
- Created relational database tables.
- Established schema relationships.

### 4. SQL Analysis

Performed:

- Transaction Analysis
- Fraud Analysis
- Customer Analysis
- Branch Performance Analysis
- KPI Development

### 5. Data Modeling

- Built Star Schema Data Model.
- Optimized relationships for reporting.

### 6. Power BI Development

- Created DAX measures.
- Developed interactive dashboards.
- Added slicers and drill-down capabilities.

### 7. Business Intelligence Reporting

- Generated operational insights.
- Identified fraud patterns.
- Delivered actionable recommendations.

---

## Data Cleaning & Preprocessing

The following preprocessing activities were performed before dashboard development:

- Data validation.
- Duplicate record verification.
- Relationship integrity checks.
- Data consistency validation.
- Schema verification.
- Data quality assessment.

---

## Exploratory Data Analysis (EDA)

The exploratory analysis focused on:

- Transaction volume trends.
- Customer demographics.
- Account activity analysis.
- Fraud transaction behavior.
- Branch performance comparison.
- Income segmentation analysis.
- Payment channel performance.

---

## Key Visualizations

### Executive Overview Dashboard

![Executive Dashboard](screenshot/Dashboard_1.png)

#### KPIs

- Total Customers
- Total Transactions
- Total Transaction Amount
- Fraud Transactions

#### Visualizations

- Transaction Volume Trend
- Transaction Type Analysis
- Active vs Dormant Accounts
- Top 10 Branches by Transactions

---

### Customer Analytics Dashboard

![Customer Dashboard](screenshot/Dashboard_2.png)

#### KPIs

- Average Customer Income
- Average Account Balance
- Active Customers
- Customers with Multiple Accounts

#### Visualizations

- Customers by City
- Customers by Age Group
- Income Distribution
- Occupation Analysis

---

### Fraud Analytics Dashboard

![Fraud Dashboard](screenshot/Dashboard_3.png)

#### KPIs

- Fraud Transactions
- Fraud Amount
- Fraud Rate %
- High-Risk Branches

#### Visualizations

- Fraud Trend Over Time
- Fraud by Payment Channel
- Fraud by Merchant Category
- Branch-wise Fraud Rate

---

### Data Model

![Data Model](screenshot/data_model.png)

---

## Key Findings

| Finding | Business Impact |
|----------|----------------|
| Over 5,000 transactions were analyzed | Provides comprehensive operational visibility |
| Active accounts significantly outnumbered dormant accounts | Indicates strong customer engagement |
| Several branches consistently handled high transaction volumes | Identifies operational hotspots |
| Customer income levels showed clear segmentation patterns | Supports targeted customer strategies |
| A small percentage of transactions were flagged as fraudulent | Highlights risk monitoring opportunities |
| Certain payment channels experienced higher fraud occurrence rates | Enables focused fraud prevention efforts |
| Multiple customers maintained more than one account | Indicates cross-product adoption |
| Transaction activity remained stable throughout the year | Demonstrates operational consistency |

---

## Business Insights

### Customer Insights

- Active customers represent the majority of account holders.
- Income distribution highlights clear customer segments.
- Multiple-account ownership is common among customers.

### Operational Insights

- Several branches consistently process high transaction volumes.
- Transaction activity remains stable across reporting periods.
- Branch performance varies significantly across locations.

### Fraud Insights

- Fraud occurrences are concentrated in specific transaction channels.
- High-risk branches require closer monitoring.
- Fraud patterns can be identified through transaction behavior analysis.

---

## Business Recommendations

| Recommendation | Expected Benefit |
|----------------|------------------|
| Strengthen monitoring of high-risk payment channels | Reduce fraud exposure |
| Implement automated fraud detection alerts | Improve fraud response time |
| Monitor high-risk branches proactively | Enhance risk management |
| Launch dormant account reactivation campaigns | Increase customer engagement |
| Improve retention strategies for high-value customers | Boost long-term profitability |
| Optimize staffing in high-volume branches | Improve operational efficiency |
| Monitor high-risk merchant categories | Reduce fraudulent activity |

---

## Key Metrics

| KPI | Value |
|------|--------|
| Total Transactions Analyzed | 5,000+ |
| Customers Analyzed | 500 |
| Accounts Analyzed | 700 |
| Branches Analyzed | 20 |
| Date Coverage | 365 Days |
| Dashboards Developed | 3 |
| Fact Records | 5,000 |
| Fraud Monitoring Dashboard | Yes |

---

## Skills Demonstrated

### Technical Skills

- SQL
- PostgreSQL
- Power BI
- DAX
- Microsoft Excel
- Data Modeling
- Star Schema Design

### Analytics Skills

- Fraud Analytics
- Customer Analytics
- Banking Analytics
- KPI Development
- Trend Analysis
- Branch Performance Analysis
- Transaction Analytics

### Business Intelligence Skills

- Dashboard Design
- Interactive Reporting
- Data Storytelling
- Executive Reporting
- Decision Support Analytics

---

## Project Structure

```text
Project-3-Fraud-Analytics-Sql
│
├── project3_schema.txt
├── README.md
│
├── dataset
│   ├── accounts_table.csv
│   ├── branches_table.csv
│   ├── customers_table.csv
│   ├── date_table.csv
│   └── transaction_table.csv
│
├── documentation
│   └── banking-fraud-doc.pdf
│
├── powerbi
│   └── Project_3_bankingFraud&transactionAnalytics.pbix
│
├── screenshot
│   ├── Dashboard_1.png
│   ├── Dashboard_2.png
│   ├── Dashboard_3.png
│   └── data_model.png
│
└── sql
    ├── dashboard_queries.sql
    └── sql_create_tables.sql
```

---

## Conclusion

The Banking Fraud & Transaction Analytics Dashboard provides a comprehensive view of banking operations, customer behavior, transaction activity, branch performance, and fraud detection metrics.

By integrating PostgreSQL, SQL, Power BI, and DAX, the project enables stakeholders to identify fraud risks, improve operational efficiency, understand customer trends, and support data-driven decision-making through interactive business intelligence reporting.

---

## Author

### Author Information

**Santhoshi Mishra**

Aspiring Data Analyst | SQL | PostgreSQL | Power BI | Excel

🔗 GitHub: [Santhoshi Mishra](https://github.com/santhoshimishra)

🔗 LinkedIn: [Santhoshi Mishra](https://www.linkedin.com/in/santhoshimishra)
