# Credit Card Fraud Analysis

## Project Overview

This project focuses on analyzing credit card transaction data
to identify fraud patterns, assess transaction risks, and
understand the factors associated with fraudulent activities.

The analysis examines transaction amounts, payment channels,
merchant categories, authentication methods, transaction
locations, and other fraud-related indicators.

SQL, Python, and Power BI are used to explore transaction
data, investigate fraud patterns, and present insights
through analytical queries and dashboard visualizations.

## Project Objectives

1. Analyze fraudulent and legitimate credit card transactions.
2. Identify transaction channels associated with higher fraud rates.
3. Examine fraud patterns across merchant categories.
4. Investigate the relationship between authentication methods
   and fraudulent transactions.
5. Compare domestic and international transaction fraud.
6. Analyze fraud amounts and transaction trends over time.
7. Present findings through an interactive Power BI dashboard.

## Tools and Technologies

- SQL (MySQL): Data querying and fraud analysis.
- Python (pandas): Data exploration and analysis.
- SQLAlchemy: Python-to-MySQL database connectivity.
- Power BI: Dashboard creation and data visualization.
- GitHub: Project documentation and portfolio presentation.

## Dataset Description

The dataset contains credit card transaction records with
26 columns covering transaction information, customer
characteristics, authentication methods, merchant risk,
transaction behavior, and fraud indicators.

The primary objective is to investigate fraud patterns
and identify factors associated with fraudulent transactions.

### 1. Transaction Information

| Column | Description |
|--------|-------------|
| transaction_id | Unique transaction identifier |
| amount_usd | Transaction amount in USD |
| merchant_category | Merchant business category |
| card_type | Type of payment card |
| channel | Transaction channel |
| device_type | Device used for the transaction |
| is_foreign_transaction | Foreign transaction indicator |

### 2. Authentication and Security

| Column | Description |
|--------|-------------|
| auth_method | Transaction authentication method |
| used_vpn | VPN usage indicator |
| ip_country_mismatch | IP country mismatch indicator |
| billing_shipping_mismatch | Billing and shipping address mismatch indicator |
| cvv_retry_count | Number of CVV retry attempts |

### 3. Customer Information

| Column | Description |
|--------|-------------|
| customer_age | Customer age |
| account_balance_usd | Account balance in USD |
| card_age_months | Card age in months |
| distance_from_home_km | Transaction distance from home |
| prior_disputes | Previous dispute indicator or count |

### 4. Transaction Behavior

| Column | Description |
|--------|-------------|
| hours_since_last_txn | Hours since previous transaction |
| txn_count_last_24h | Transactions in the previous 24 hours |
| velocity_score | Transaction velocity score |
| time_of_day_hour | Transaction hour |
| day_of_week | Transaction day of the week |
| is_new_merchant | New merchant indicator |

### 5. Risk and Fraud Indicators

| Column | Description |
|--------|-------------|
| merchant_risk_score | Merchant risk score |
| is_ai_generated_scam_attempt | AI-generated scam attempt indicator |
| is_fraud | Fraud classification indicator |

### Target Variable

The target variable is `is_fraud`.

- 0: Legitimate transaction
- 1: Fraudulent transaction

## Python Fraud Analysis

Python and pandas were used to investigate fraudulent
transactions and analyze fraud-related patterns.

### Analysis Performed

1. High-Value Fraud Transactions
   - Filtered fraudulent transactions exceeding $100.

2. Total Fraudulent Transactions
   - Calculated the number of fraudulent transactions.

3. Legitimate Transaction Amount
   - Calculated the total transaction amount for
     legitimate transactions.

4. Fraud Transaction Statistics
   - Calculated the sum, mean, maximum, and minimum
     transaction amounts for fraudulent transactions.

5. Fraud by Merchant Category
   - Calculated the number of fraudulent transactions
     within each merchant category.

6. Fraud Rate by Merchant Category
   - Calculated the percentage of fraudulent transactions
     within each merchant category.

### Pandas Functions Used

- query()
- groupby()
- agg()
- sum()
- mean()
- count()
- sort_values()
- reset_index()
- round()

## SQL Fraud Analysis

MySQL was used to investigate credit card fraud patterns
across transaction categories, channels, authentication
methods, and geographical transaction types.

### 1. Fraud Analysis by Transaction Channel

- Calculated fraudulent transaction counts by channel.
- Analyzed fraud rates across transaction channels.
- Compared the contribution of different channels
  to overall fraudulent transactions.

### 2. Fraud Analysis by Merchant Category

- Identified merchant categories with higher fraud counts.
- Calculated fraud rates by merchant category.
- Ranked merchant categories based on fraudulent transactions.

### 3. Authentication Method Analysis

- Analyzed fraudulent transactions by authentication method.
- Compared fraud rates across authentication methods.

### 4. Domestic vs Foreign Transactions

- Classified transactions as domestic or foreign.
- Compared fraud counts and fraud rates
  between domestic and foreign transactions.

### 5. Advanced SQL Analysis

The analysis included:

- Common Table Expressions (CTEs)
- Subqueries
- GROUP BY and HAVING
- Aggregate functions
- CASE statements
- Window functions
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- PARTITION BY

These SQL techniques were used to aggregate
transaction data, compare fraud patterns,
and rank transaction categories.

## 📊 Power BI Dashboard

The following dashboard visualizes credit card fraud patterns, transaction risks, and key fraud indicators.
![Credit Card Fraud Analysis Dashboard](Powerbi_dashboard/fraud_analysis_dashboard.png)
