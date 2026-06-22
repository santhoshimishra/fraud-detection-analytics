-- =========================================
-- TABLE 1: CUSTOMERS
-- =========================================

CREATE TABLE customers (
    customer_id VARCHAR(8) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    age INT,
    city VARCHAR(50),
    occupation VARCHAR(100),
    annual_income NUMERIC(12,2),
    customer_since DATE
);

-- =========================================
-- TABLE 2: BRANCHES
-- =========================================

CREATE TABLE branches (
    branch_id VARCHAR(5) PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    state VARCHAR(50),
    manager_name VARCHAR(100)
);

-- =========================================
-- TABLE 3: ACCOUNTS
-- =========================================

CREATE TABLE accounts (
    account_id VARCHAR(8) PRIMARY KEY,
    customer_id VARCHAR(8) NOT NULL,
    account_type VARCHAR(30),
    account_open_date DATE,
    account_status VARCHAR(20),
    branch_id VARCHAR(5),
    balance NUMERIC(15,2),

    CONSTRAINT fk_accounts_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT fk_accounts_branch
        FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
);

-- =========================================
-- TABLE 4: DATE_TABLE
-- =========================================

CREATE TABLE date_table (
    date DATE PRIMARY KEY,
    day INT,
    month INT,
    month_name VARCHAR(20),
    quarter VARCHAR(2),
    year INT,
    week_no INT,
    weekday VARCHAR(20),
    is_weekend VARCHAR(3)
);

-- =========================================
-- TABLE 5: TRANSACTIONS
-- =========================================

CREATE TABLE transactions (
    transaction_id VARCHAR(14) PRIMARY KEY,
    account_id VARCHAR(8) NOT NULL,
    customer_id VARCHAR(8) NOT NULL,
    branch_id VARCHAR(5) NOT NULL,
    transaction_date DATE NOT NULL,
    transaction_type VARCHAR(50),
    transaction_amount NUMERIC(15,2),
    payment_channel VARCHAR(50),
    merchant_category VARCHAR(50),
    transaction_status VARCHAR(20),

    is_fraud INT NOT NULL
        CHECK (is_fraud IN (0,1)),

    CONSTRAINT fk_transactions_account
        FOREIGN KEY (account_id)
        REFERENCES accounts(account_id),

    CONSTRAINT fk_transactions_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT fk_transactions_branch
        FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id),

    CONSTRAINT fk_transactions_date
        FOREIGN KEY (transaction_date)
        REFERENCES date_table(date)
);