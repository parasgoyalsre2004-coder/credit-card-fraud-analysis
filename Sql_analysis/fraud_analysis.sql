create database credit_card_analysis;
use credit_card_analysis;
select * from credit_card_transactions;


-- What is the overall fraud rate in the dataset?

with transactions as(select count(transaction_id) as fraud_transaction from
 credit_card_transactions where is_fraud = 1)
 select (fraud_transaction*100/(select count(transaction_id) as total_count from
 credit_card_transactions)) as fraud_pct from transactions;
                    
--  or --

select round(sum(is_fraud)*100.0/count(transaction_id),2) as fraudrate_pct
from credit_card_transactions;


-- fraud rate by authentication method --

select auth_method, sum(is_fraud) as fraud_transaction,
 round(sum(is_fraud)*100.0/count(transaction_id),2) as fraudrate_pct
from credit_card_transactions group by auth_method;

-- Which merchant categories contribute the most fraudulent transactions --

select merchant_category, sum(is_fraud) as fraud_transactions from 
credit_card_transactions group by merchant_category order by fraud_transactions desc;


-- "Which merchant category has the highest fraud rate --

select merchant_category, sum(is_fraud) as fraud_transactions, round(sum(is_fraud)*100.0/count(transaction_id),2) as fraudrate_pct
from credit_card_transactions group by merchant_category order by fraudrate_pct desc;


-- What percentage of all fraud cases comes from each merchant category --


SELECT 
    merchant_category,
    SUM(is_fraud) AS fraud_transactions,
    ROUND(SUM(is_fraud) * 100.0 / (SELECT 
                    SUM(is_fraud)
                FROM
                    credit_card_transactions),
            2) AS fraudrate_contribution_pct
FROM
    credit_card_transactions
GROUP BY merchant_category
ORDER BY fraudrate_contribution_pct DESC;

-- What percentage of total fraud is contributed by foreign and domestic transactions --

with country_type as(select transaction_id, case when is_foreign_transaction = 1 then 'foreign_transaction'
when is_foreign_transaction = 0 then 'domestic_transaction' end as transaction_type 
from credit_card_transactions)
select transaction_type,
round(sum(is_fraud)*100.0/(select sum(is_fraud)from credit_card_transactions),2)
as fraud_pct_bycountry from country_type inner join credit_card_fraud as cc
on cc.transaction_id = country_type.transaction_id group by transaction_type;


-- Are foreign transactions riskier than domestic transactions --

SELECT
    CASE
        WHEN is_foreign_transaction = 1 THEN 'Foreign Transaction'
        ELSE 'Domestic Transaction'
    END AS transaction_type,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,
    ROUND(
        SUM(is_fraud) * 100.0 / COUNT(*),
        2
    ) AS fraud_rate_pct
FROM credit_card_transactions
GROUP BY
    CASE
        WHEN is_foreign_transaction = 1 THEN 'Foreign Transaction'
        ELSE 'Domestic Transaction'
    END
ORDER BY fraud_rate_pct DESC;

-- Rank merchant categories based on the number of fraudulent transactions --
-- with the highest fraud count receiving Rank 1 --
with merchant_fraud_transaction as(
select merchant_category, sum(is_fraud) as fraud_transaction
from credit_card_transactions group by merchant_category),
fraud_rank as(select merchant_category, fraud_transaction, dense_rank()
over (order by fraud_transaction desc)
as merchant_fraud_rank
from merchant_fraud_transaction)
select merchant_category, fraud_transaction, merchant_fraud_rank from fraud_rank
where merchant_fraud_rank = 1;

-- Which merchant category has the highest number of fraud transactions --
-- within each transaction channel --

with fraud_by_category as(select merchant_category,channel, sum(is_fraud) as fraud_transaction from
credit_card_transactions group by merchant_category, channel),
ranked_category as(select merchant_category,channel, fraud_transaction,
 dense_rank() over(partition by channel order by fraud_transaction desc)
as fraud_rank from fraud_by_category)
select merchant_category, channel, fraud_transaction, fraud_rank
from ranked_category where fraud_rank = 1;

-- Find all transactions whose amount is greater than --
--  the average transaction amount --

select transaction_id, amount_usd from
credit_card_transactions where amount_usd > (select avg(amount_usd) from
credit_card_transactions);

-- Find all fraudulent transactions whose amount is greater than --
-- the average fraudulent transaction amount --

SELECT 
    transaction_id, amount_usd
FROM
    credit_card_transactions
WHERE
    is_fraud = 1
        AND amount_usd > (SELECT 
            AVG(amount_usd)
        FROM
            credit_card_transactions
        WHERE
            is_fraud = 1);

-- Find merchant categories whose fraud transaction count is greater than --
-- the average fraud transaction count across all merchant categories --

with fraud_by_category as(select merchant_category, sum(is_fraud) as fraud_count
from credit_card_transactions group by merchant_category)
select merchant_category, fraud_count from fraud_by_category
where fraud_count > (select sum(is_fraud)/count(distinct merchant_category) 
from credit_card_transactions);

-- or

with fraud_by_category as(select merchant_category, sum(is_fraud) as fraud_count
from credit_card_transactions group by merchant_category)
select merchant_category, fraud_count from fraud_by_category
where fraud_count > (select avg(fraud_count) 
from fraud_by_category);

