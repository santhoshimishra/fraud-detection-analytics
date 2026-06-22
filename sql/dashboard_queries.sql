-- =====================================================
-- DASHBOARD 1 : EXECUTIVE OVERVIEW
-- =====================================================

-- KPI: Total Customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- KPI: Total Accounts
SELECT COUNT(*) AS total_accounts
FROM accounts;

-- KPI: Total Transactions
SELECT COUNT(*) AS total_transactions
FROM transactions;

-- KPI: Total Transaction Amount
SELECT SUM(transaction_amount) AS total_transaction_amount
FROM transactions;

-- Chart: Transaction Volume Trend
SELECT
    DATE_TRUNC('month', transaction_date) AS month,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY month
ORDER BY month;

-- Chart: Transaction Type Analysis
SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    SUM(transaction_amount) AS total_amount
FROM transactions
GROUP BY transaction_type
ORDER BY total_transactions DESC;

-- Chart: Active vs Dormant Accounts
SELECT
    account_status,
    COUNT(*) AS total_accounts
FROM accounts
GROUP BY account_status;

-- Chart: Top 10 Branches by Transactions
SELECT
    b.branch_name,
    COUNT(t.transaction_id) AS transaction_count
FROM transactions t
JOIN branches b
ON t.branch_id = b.branch_id
GROUP BY b.branch_name
ORDER BY transaction_count DESC
LIMIT 10;



-- =====================================================
-- DASHBOARD 2 : CUSTOMER ANALYTICS
-- =====================================================

-- KPI: Average Customer Income
SELECT
    ROUND(AVG(annual_income),2) AS avg_customer_income
FROM customers;

-- KPI: Active Customers
SELECT
    COUNT(DISTINCT customer_id) AS active_customers
FROM transactions;

-- KPI: Average Account Balance
SELECT
    ROUND(AVG(balance),2) AS avg_account_balance
FROM accounts;

-- KPI: Customers with Multiple Accounts
SELECT
    COUNT(*) AS customers_with_multiple_accounts
FROM (
    SELECT customer_id
    FROM accounts
    GROUP BY customer_id
    HAVING COUNT(account_id) > 1
) x;

-- Chart: Customers by City
SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;

-- Chart: Customers by Age Group
SELECT
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS age_group,
    COUNT(*) AS total_customers
FROM customers
GROUP BY age_group
ORDER BY age_group;

-- Chart: Income Distribution
SELECT
    CASE
        WHEN annual_income < 500000 THEN 'Low Income'
        WHEN annual_income BETWEEN 500000 AND 1000000 THEN 'Middle Income'
        ELSE 'High Income'
    END AS income_group,
    COUNT(*) AS customer_count
FROM customers
GROUP BY income_group
ORDER BY customer_count DESC;

-- Chart: Occupation Analysis
SELECT
    occupation,
    COUNT(*) AS total_customers
FROM customers
GROUP BY occupation
ORDER BY total_customers DESC;



-- =====================================================
-- DASHBOARD 3 : FRAUD ANALYTICS
-- =====================================================

-- KPI: Fraud Transactions
SELECT
    COUNT(*) AS fraud_transactions
FROM transactions
WHERE is_fraud = 1;

-- KPI: Fraud Amount
SELECT
    SUM(transaction_amount) AS fraud_amount
FROM transactions
WHERE is_fraud = 1;

-- KPI: Fraud Rate Percentage
SELECT
    ROUND(
        100.0 * SUM(is_fraud) / COUNT(*),
        2
    ) AS fraud_rate_percent
FROM transactions;

-- KPI: High Risk Branches
SELECT COUNT(DISTINCT branch_id) AS high_risk_branches
FROM transactions
WHERE is_fraud = 1;

-- Chart: Fraud Trend Over Time
SELECT
    DATE_TRUNC('month', transaction_date) AS month,
    COUNT(*) AS fraud_transactions
FROM transactions
WHERE is_fraud = 1
GROUP BY month
ORDER BY month;

-- Chart: Fraud by Payment Channel
SELECT
    payment_channel,
    COUNT(*) AS fraud_transactions
FROM transactions
WHERE is_fraud = 1
GROUP BY payment_channel
ORDER BY fraud_transactions DESC;

-- Chart: Fraud by Merchant Category
SELECT
    merchant_category,
    COUNT(*) AS fraud_transactions
FROM transactions
WHERE is_fraud = 1
GROUP BY merchant_category
ORDER BY fraud_transactions DESC;

-- Chart: Branch-wise Fraud Rate
SELECT
    b.branch_name,
    ROUND(
        100.0 * SUM(is_fraud) / COUNT(*),
        2
    ) AS fraud_rate
FROM transactions t
JOIN branches b
ON t.branch_id = b.branch_id
GROUP BY b.branch_name
ORDER BY fraud_rate DESC;

-- =====================================================
-- SECTION 4 : ADVANCED SQL ANALYSIS
-- =====================================================
-- 1. Top 10 Customers by Transaction Amount
SELECT
    c.customer_id,
    c.customer_name,
    SUM(t.transaction_amount) AS total_amount
FROM transactions t
JOIN customers c
ON t.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_amount DESC
LIMIT 10;


-- 2. Customers with Multiple Accounts
SELECT
    customer_id,
    COUNT(account_id) AS total_accounts
FROM accounts
GROUP BY customer_id
HAVING COUNT(account_id) > 1
ORDER BY total_accounts DESC;


-- 3. Dormant Accounts with High Balance
SELECT
    account_id,
    customer_id,
    balance
FROM accounts
WHERE account_status = 'Dormant'
ORDER BY balance DESC;


-- 4. Fraud % by Payment Channel
SELECT
    payment_channel,
    ROUND(
        100.0 * SUM(is_fraud) / COUNT(*),
        2
    ) AS fraud_percentage
FROM transactions
GROUP BY payment_channel
ORDER BY fraud_percentage DESC;


-- 5. Month-over-Month Transaction Growth
WITH monthly_transactions AS (
    SELECT
        DATE_TRUNC('month', transaction_date) AS month,
        SUM(transaction_amount) AS total_amount
    FROM transactions
    GROUP BY month
)
SELECT
    month,
    total_amount,
    LAG(total_amount) OVER (ORDER BY month) AS previous_month,
    ROUND(
        100.0 * 
        (total_amount - LAG(total_amount) OVER (ORDER BY month)) 
        / NULLIF(LAG(total_amount) OVER (ORDER BY month), 0),
        2
    ) AS growth_percent
FROM monthly_transactions;


-- 6. Running Transaction Total
SELECT
    transaction_date,
    transaction_amount,
    SUM(transaction_amount) OVER (
        ORDER BY transaction_date
    ) AS running_total
FROM transactions;


-- 7. Top Merchant Categories
SELECT
    merchant_category,
    SUM(transaction_amount) AS total_amount
FROM transactions
GROUP BY merchant_category
ORDER BY total_amount DESC;


-- 8. Window Function Ranking
SELECT
    customer_id,
    SUM(transaction_amount) AS total_amount,
    RANK() OVER (
        ORDER BY SUM(transaction_amount) DESC
    ) AS customer_rank
FROM transactions
GROUP BY customer_id;


-- 9. CTE-Based Analysis
WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(transaction_amount) AS total_spent
    FROM transactions
    GROUP BY customer_id
)
SELECT
    customer_id,
    total_spent
FROM customer_spending
WHERE total_spent > (
    SELECT AVG(total_spent)
    FROM customer_spending
)
ORDER BY total_spent DESC;















