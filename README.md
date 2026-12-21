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

## Power BI Dashboard Analysis

Power BI was used to create an interactive dashboard
for exploring credit card fraud patterns and
visualizing key transaction metrics.

### Dashboard Objectives

The dashboard was developed to:

1. Monitor fraudulent and legitimate transactions.
2. Examine fraud rates across transaction categories.
3. Compare fraud patterns across payment channels.
4. Analyze fraud associated with authentication methods.
5. Identify transaction categories requiring closer investigation.

### Key Performance Indicators (KPIs)

The dashboard presents important fraud-related metrics
to provide an overview of transaction activity and
fraud exposure.

### Fraud Pattern Analysis

Visualizations were developed to compare fraudulent
transactions across different categories and transaction
characteristics.

These comparisons help identify potential risk patterns
and support data-driven fraud investigation.

### Interactive Analysis

The dashboard provides a visual interface for exploring
fraud patterns and comparing transaction characteristics
across different segments.
## Key Findings and Business Insights


### 1. Overall Fraud Performance

The analysis identified:

- Total Transactions: Approximately 20,000
- Fraudulent Transactions: 339
- Overall Fraud Rate: 1.70%
- Total Transaction Amount: $2.65M
- Amount Lost to Fraud: $61.44K

Although fraudulent transactions represented only
1.70% of total transactions, they resulted in
significant financial losses.

### 2. Transaction Velocity and Fraud Risk

Fraud rates increased substantially as transaction
velocity scores increased.

- Velocity Score 0: 0.59%
- Velocity Score 30: 3.13%
- Velocity Score 50: 7.36%
- Velocity Score 60: 10.00%
- Velocity Score 70: 20.00%

Business Insight:
Higher transaction velocity was associated with
increased fraud rates.

Transaction velocity could therefore be an
important indicator when investigating
suspicious transaction activity.

### 3. Foreign Transaction Analysis

- Foreign Transactions: 5.89% fraud rate
- Domestic Transactions: 1.42% fraud rate

Business Insight:
Foreign transactions showed a considerably
higher fraud rate than domestic transactions.

This suggests that international transactions
may require additional risk monitoring.

### 4. IP Country Mismatch Analysis

- IP Country Mismatch: 7.80% fraud rate
- No IP Country Mismatch: 1.32% fraud rate

Business Insight:
Transactions involving an IP country mismatch
were associated with substantially higher fraud rates.

IP country mismatch may therefore be a useful
indicator in fraud risk assessment.

### 5. AI-Generated Scam Attempt Analysis

- AI-Generated Scam Indicator = True: 9.07%
- AI-Generated Scam Indicator = False: 1.55%

Business Insight:
Transactions flagged as potential AI-generated
scam attempts demonstrated a significantly
higher fraud rate.

This highlights the importance of examining
scam-related indicators when assessing
transaction risk.

### 6. Fraud Analysis by Transaction Channel

Fraud rates varied across payment channels:

- Online: 1.98%
- ATM: 1.82%
- In-App: 1.61%
- POS: 1.52%
- Contactless: 1.41%

Business Insight:
Online transactions recorded the highest
fraud rate among the analyzed channels.

However, fraud was observed across all channels,
indicating that fraud monitoring should not
focus exclusively on online transactions.

### 7. Authentication Method Analysis

The dashboard revealed differences in fraud
rates across authentication methods.

Transactions without authentication showed
the highest fraud rate among the displayed
authentication categories.

Biometric authentication showed the lowest
fraud rate.

Business Insight:
Authentication method was associated with
differences in observed fraud rates.

These findings support further investigation
into the relationship between authentication
practices and transaction security.

### 1. Authentication Method Analysis
![Authentication Analysis](authentication_fraud.png)

### 2. Merchant Category Fraud Rate
![Merchant Fraud Rate](merchant_fraud_rate.png)

### 3. Merchant Fraud Contribution
![Fraud Contribution](merchant_fraud_contribution.png)

### 4. Foreign vs Domestic Transaction Analysis

![Foreign vs Domestic Fraud Analysis](foreign_domestic_fraud.png)

**Key Findings:**
- Foreign transactions recorded a fraud rate of 5.89%.
- Domestic transactions recorded a fraud rate of 1.42%.
- Foreign transactions had approximately 4.15 times the fraud rate.


## 📊 Power BI Dashboard

The following dashboard visualizes credit card fraud patterns, transaction risks, and key fraud indicators.
![Credit Card Fraud Analysis Dashboard](Powerbi_dashboard/fraud_analysis_dashboard.png)

## Business Problems, Analytical Methods and Recommendations

### 1. Identifying High-Risk Transaction Channels

Business Problem:
Which transaction channels show higher fraud rates?

Analytical Approach:
- Grouped transactions by payment channel.
- Calculated fraudulent transaction counts.
- Calculated fraud rates using the ratio of
  fraudulent transactions to total transactions.
- Compared results across payment channels.

Tools Used:
MySQL (GROUP BY, SUM, COUNT), Power BI

Finding:
Online transactions recorded the highest
fraud rate at 1.98%.

Recommendation:
Prioritize monitoring of online transactions
while maintaining fraud detection across
all payment channels.


### 2. Investigating Transaction Velocity

Business Problem:
Does transaction velocity help identify
potentially fraudulent transactions?

Analytical Approach:
- Grouped transactions into velocity score ranges.
- Calculated fraud rates for each group.
- Compared fraud rates across increasing
  velocity scores.
- Visualized the relationship using Power BI.

Tools Used:
SQL, Power BI

Finding:
Fraud rates increased from 0.59% in the
lowest displayed velocity group to 20%
in the highest displayed group.

Recommendation:
Consider transaction velocity as a potential
risk indicator for further investigation.


### 3. Analyzing Authentication Methods

Business Problem:
How do fraud rates differ across
authentication methods?

Analytical Approach:
- Grouped transactions by authentication method.
- Calculated fraud counts and fraud rates.
- Compared authentication categories.
- Visualized the results using Power BI.

Tools Used:
SQL, Power BI

Finding:
Transactions without authentication showed
the highest fraud rate, while biometric
authentication showed the lowest.

Recommendation:
Investigate whether stronger authentication
requirements could help reduce fraud exposure.


### 4. Investigating Geographical Risk Indicators

Business Problem:
Are foreign transactions and IP country
mismatches associated with higher fraud rates?

Analytical Approach:
- Compared domestic and foreign transactions.
- Calculated fraud rates for both groups.
- Analyzed transactions with and without
  IP country mismatches.
- Compared the resulting fraud rates.

Tools Used:
SQL (CASE, GROUP BY), Power BI

Findings:
- Foreign transaction fraud rate: 5.89%
- Domestic transaction fraud rate: 1.42%
- IP country mismatch fraud rate: 7.80%
- No IP country mismatch fraud rate: 1.32%

Recommendation:
Consider geographical inconsistencies as
additional indicators in fraud risk assessment.


### 5. Investigating AI-Generated Scam Indicators

Business Problem:
Are transactions flagged as potential
AI-generated scam attempts associated
with increased fraud rates?

Analytical Approach:
- Separated transactions based on the
  AI-generated scam indicator.
- Calculated fraud rates for each group.
- Compared fraud exposure between groups.

Tools Used:
SQL, Power BI

Finding:
Transactions flagged as possible AI-generated
scam attempts recorded a 9.07% fraud rate,
compared with 1.55% for unflagged transactions.

Recommendation:
Include scam-related indicators in further
fraud monitoring and risk investigations.
