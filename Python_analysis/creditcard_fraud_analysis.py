import pandas as pd
from sqlalchemy import create_engine
df = pd.read_csv("C:\\Users\\paras\\OneDrive\\Desktop\\creditcarddata\\credit_card_fraud_2026.csv")
print(df)
print(df.isnull().sum())
print(df.info())
print(df.describe())
print(df.duplicated().sum())

## Find all fraudulent transactions
# where the transaction amount is greater than ₹100.
high_amount_df = df.query("amount_usd > 100 and is_fraud == 1")

print(high_amount_df)

# Find the total number of fraudulent transactions in your dataset using Pandas.

total_fraud_transactions = df[df["is_fraud"] == 1].shape[0]
print("Total number of fraudulent transactions:", total_fraud_transactions)

#calculate the total transaction amount of legitimate transactions
# (is_fraud == 0).

total_legit_transaction_amount = df[df["is_fraud"] == 0]["amount_usd"].agg("sum")
print("Total transaction amount of legitimate transactions:", total_legit_transaction_amount)

#For fraudulent transactions (is_fraud == 1), calculate:

#Total transaction amount using sum
#Average transaction amount using mean
#Maximum transaction amount using max
#Minimum transaction amount using min

fraud_stats = df[df["is_fraud"] == 1]["amount_usd"].agg(
    ["sum", "mean", "max", "min"]
)

print(fraud_stats)

#calculate the total number of fraudulent transactions for each merchant category.

total_fraud_by_category = df[df["is_fraud"] == 1].groupby("merchant_category")["is_fraud"].count().sort_values(ascending=False)
total_fraud_by_category = total_fraud_by_category.reset_index(name="total_fraud_transactions")
print(total_fraud_by_category)

#Calculate the fraud rate (%) for each merchant_category.

fraud_rate = df["is_fraud"].mean() * 100

fraud_rate_by_category = df.groupby("merchant_category")["is_fraud"].mean() * 100
fraud_rate_by_category = fraud_rate_by_category.sort_values(ascending=False).round(2)
print(fraud_rate_by_category)


