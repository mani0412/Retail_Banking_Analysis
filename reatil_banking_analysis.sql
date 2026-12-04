CREATE DATABASE retail_banking_analysis;

USE retail_banking_analysis;
CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth VARCHAR (20) NOT NULL,
    gender VARCHAR(20),
    city VARCHAR(100),
    state VARCHAR(50),
    customer_since VARCHAR(20) NOT NULL,
    kyc_status VARCHAR(30),
    segment VARCHAR(50),
    annual_income DECIMAL(15,2),
    credit_score INT,
    is_active VARCHAR(10)
);

CREATE TABLE branches (
    branch_id VARCHAR(20) PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    city VARCHAR(100),
    state VARCHAR(50),
    region VARCHAR(50),
    opening_date VARCHAR(20) NOT NULL,
    employee_count INT
);

CREATE TABLE accounts (
    account_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    branch_id VARCHAR(20) NOT NULL,
    account_type VARCHAR(50),
    open_date VARCHAR (20) NOT NULL,
    close_date VARCHAR(20) NOT NULL,
    current_balance DECIMAL(15,2) DEFAULT 0,
    interest_rate DECIMAL(5,2) DEFAULT 0,
    overdraft_limit DECIMAL(15,2) DEFAULT 0,
    status VARCHAR(30),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
);

CREATE TABLE loans (
    loan_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    branch_id VARCHAR(20) NOT NULL,
    loan_type VARCHAR(50),
    principal_amount DECIMAL(15,2),
    interest_rate DECIMAL(5,2),
    tenure_months INT,
    disbursement_date VARCHAR(20) NOT NULL,
    maturity_date VARCHAR(20) NOT NULL,
    emi_amount DECIMAL(15,2),
    outstanding_balance DECIMAL(15,2),
    loan_status VARCHAR(50),
    purpose VARCHAR(100),
FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
);

CREATE TABLE loan_payments (
    payment_id VARCHAR(20) PRIMARY KEY,
    loan_id VARCHAR(20) NOT NULL,
    payment_date VARCHAR (20) NOT NULL,
    scheduled_amount DECIMAL(15,2),
    paid_amount DECIMAL(15,2),
    principal_paid DECIMAL(15,2),
    interest_paid DECIMAL(15,2),
    penalty DECIMAL(15,2) DEFAULT 0,
    days_late INT DEFAULT 0,
    payment_method VARCHAR(50),
    status VARCHAR(50),
FOREIGN KEY (loan_id)
        REFERENCES loans(loan_id)
);

CREATE TABLE cards (
    card_id VARCHAR(20) PRIMARY KEY,
    account_id VARCHAR(20) NOT NULL,
    card_type VARCHAR(30),
    issue_date VARCHAR (20) NOT NULL,
    expiry_date VARCHAR (20) NOT NULL,
    credit_limit DECIMAL(15,2) DEFAULT 0,
    outstanding_balance DECIMAL(15,2) DEFAULT 0,
    reward_points INT DEFAULT 0,
    is_active VARCHAR(10),
    network VARCHAR(30),
FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);

CREATE TABLE transactions (
    transaction_id VARCHAR(20) PRIMARY KEY,
    account_id VARCHAR(20) NOT NULL,
    transaction_date varchar(20),
    transaction_time TIME,
    transaction_type VARCHAR(50),
    amount DECIMAL(15,2),
    channel VARCHAR(50),
    description VARCHAR(100),
    balance_after DECIMAL(15,2),
    status VARCHAR(30),
	FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);
show tables;
select * from customers;
select * from branches;
select * from accounts;
select * from cards;
select * from transactions;
select * from loans;
select * from loan_payments;

-- Sprint 3 Basic Analysis

ALTER TABLE customers
modify column date_of_birth DATE NOT NULL;

ALTER TABLE branches
modify column opening_date DATE NOT NULL;

ALTER TABLE accounts
modify column open_date DATE NOT NULL;

 ALTER TABLE accounts
 MODIFY COLUMN close_date VARCHAR(20) NULL;

update accounts set close_date = NULL
where close_date = '';

ALTER TABLE accounts
 MODIFY COLUMN close_date DATE NULL;
 DESC ACCOUNTS;
 
 ALTER TABLE loans
 MODIFY COLUMN disbursement_date DATE NULL;
 
 ALTER TABLE loans
 MODIFY COLUMN maturity_date DATE NULL;
 
 ALTER TABLE loan_payments
 MODIFY COLUMN payment_date DATE NOT NULL;
 
 ALTER TABLE cards
 MODIFY COLUMN issue_date DATE NOT NULL;
 
 ALTER TABLE cards
 MODIFY COLUMN expiry_date DATE NOT NULL;
 
 ALTER TABLE transactions
 MODIFY COLUMN transaction_date DATE;
 DESC TRANSACTIONS;
 
 -- Sprint 3:Basic Analysis
 
 -- 11.	What is the total number of customers?
 select count(*) as total_customers from customers;
 
 -- 12.	What is the total number of accounts?
 select count(*) as total_accounts from accounts;
 
 -- 13.	What are the different account types available?
 select * from accounts;
 select DISTINCT account_type from accounts;
 
 -- 14.	How many customers are currently active?
 select * from customers;
 select count(*) from customers WHERE is_active = 'YES';
 
 -- 15.	What are the different transaction types available?
 
 select * from transactions;
 select DISTINCT transaction_type from transactions;
 
 -- 16.	What is the total amount of completed transactions?
 select * from transactions;
 select sum(amount) as total_amount from transactions;
 
 -- 17.	What are the different loan types available?
 select * from loans;
 select DISTINCT loan_type from loans;
 
--  18.	What is the total number of loans?
select * from loans;
select count(*) as total_loans from loans;

-- 19.	What are the different card types available?
select * from cards;
select DISTINCT card_type from cards;

-- 20.	What is the total outstanding loan balance?
select * from loans;
select sum(outstanding_balance) as total_outstanding_balance from loans;

-- Sprint 4:
-- Q1.How many customers belong to each segment?
SELECT 
    segment,
    COUNT(*) AS total_customers
FROM customers
GROUP BY segment
ORDER BY total_customers DESC;

-- Q2.What is the gender distribution across customer ?
SELECT 
    gender,
    COUNT(customer_id) AS total_customers
FROM customers
GROUP BY gender
ORDER BY total_customers DESC;

-- Q3.How are customers distributed across different cities and states?
SELECT 
    state,
    city,
    COUNT(customer_id) AS total_customers
FROM customers
GROUP BY state, city
ORDER BY total_customers DESC;

-- Q4.How do average annual income and average credit score differ across customer segments?
SELECT 
    segment,
    ROUND(AVG(annual_income), 2) AS avg_annual_income,
    ROUND(AVG(credit_score), 2) AS avg_credit_score
FROM customers
GROUP BY segment
ORDER BY avg_annual_income DESC;

-- Q5.How are customer activity status and KYC status distributed?
SELECT 
    is_active,
    kyc_status,
    COUNT(customer_id) AS total_customers
FROM customers
GROUP BY is_active, kyc_status
ORDER BY total_customers DESC;

-- Q6.How many years has each customer been associated with the bank?
SELECT 
    customer_id,
    first_name,
    last_name,
    customer_since,
    TIMESTAMPDIFF(YEAR, customer_since, CURDATE()) AS tenure_years
FROM customers
ORDER BY tenure_years DESC;
 
 -- 4.2 
 -- Q1.How many accounts are available for each account type?
 SELECT 
    account_type,
    COUNT(account_id) AS total_accounts
FROM accounts
GROUP BY account_type
ORDER BY total_accounts DESC;
-- Q2.Which customers have the highest number of bank accounts?
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(a.account_id) AS total_accounts
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
GROUP BY 
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_accounts DESC;

-- Q3.What is the total and average account balance for each account type?
SELECT 
    account_type,
    ROUND(SUM(current_balance), 2) AS total_balance,
    ROUND(AVG(current_balance), 2) AS average_balance
FROM accounts
GROUP BY account_type
ORDER BY total_balance DESC;

-- Q4.Which branches have the highest number of accounts?
SELECT 
    b.branch_id,
    b.branch_name,
    COUNT(a.account_id) AS total_accounts
FROM branches b
JOIN accounts a
    ON b.branch_id = a.branch_id
GROUP BY 
    b.branch_id,
    b.branch_name
ORDER BY total_accounts DESC;

-- Q5.What is the average interest rate for each account type?
SELECT 
    account_type,
    ROUND(AVG(interest_rate), 2) AS average_interest_rate
FROM accounts
GROUP BY account_type
ORDER BY average_interest_rate DESC;

-- Q6.How do active and closed accounts differ in terms of number of accounts and average balance?
SELECT 
    status,
    COUNT(account_id) AS total_accounts,
    ROUND(AVG(current_balance), 2) AS average_balance
FROM accounts
GROUP BY status
ORDER BY total_accounts DESC;

-- 4.3
-- Q1.Which transaction types are used most frequently, and what is the total amount for each type? 
SELECT 
    transaction_type,
    COUNT(transaction_id) AS total_transactions,
    SUM(amount) AS total_transaction_amount
FROM transactions
GROUP BY transaction_type
ORDER BY total_transactions DESC;

-- Q2.Which transaction channels are used most frequently by customers?
SELECT 
    channel,
    COUNT(transaction_id) AS total_transactions
FROM transactions
GROUP BY channel
ORDER BY total_transactions DESC;

-- Q3.What are the total, average, minimum, and maximum transaction amounts?
SELECT 
    SUM(amount) AS total_amount,
    ROUND(AVG(amount), 2) AS average_amount,
    MIN(amount) AS minimum_amount,
    MAX(amount) AS maximum_amount
FROM transactions;

-- Q4.What are the most common transaction descriptions?
SELECT 
    description,
    COUNT(transaction_id) AS total_transactions
FROM transactions
GROUP BY description
ORDER BY total_transactions DESC;

-- Q5.How does the number and total value of transactions vary by month?
SELECT 
    DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
    COUNT(transaction_id) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY transaction_month;
-- Q6.Which customers have the highest transaction activity?
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_transaction_amount
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.account_id
GROUP BY 
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_transactions DESC;

-- Q7.How do different transaction types affect the account balance after a transaction?
SELECT 
    transaction_type,
    COUNT(transaction_id) AS total_transactions,
    ROUND(AVG(balance_after), 2) AS average_balance_after
FROM transactions
GROUP BY transaction_type
ORDER BY average_balance_after DESC;
-- 4.4
-- Sprint 4.4 — Evaluate Loan Performance and Repayment
-- 1. Compare different loan types Question: Which loan type has the highest total loan amount?
SELECT
    loan_type,
    SUM(principal_amount) AS total_loan_amount
FROM loans
GROUP BY loan_type
ORDER BY total_loan_amount DESC
LIMIT 1;

-- 2. Which loan purpose has the highest average loan amount?
SELECT
    purpose,
    AVG(principal_amount) AS average_loan_amount
FROM loans
GROUP BY purpose
ORDER BY average_loan_amount DESC
LIMIT 1;


-- 3. Which loan has the highest outstanding balance?
SELECT
    loan_id,
    outstanding_balance
FROM loans
ORDER BY outstanding_balance DESC
LIMIT 1;

-- 4. Which loan status has the highest number of loans?
SELECT
    loan_status,
    COUNT(*) AS loan_count
FROM loans
GROUP BY loan_status
ORDER BY loan_count DESC
LIMIT 1;

-- Q-5. Identify loans with repayment delays
SELECT COUNT(DISTINCT loan_id) AS delayed_loans
FROM loan_payments
WHERE days_late > 0;

-- Q.6. Examine penalties and late payments
SELECT
    loan_id,
    SUM(penalty) AS total_penalty
FROM loan_payments
GROUP BY loan_id
ORDER BY total_penalty DESC
LIMIT 1;

-- Q.7. Compare repayment behaviour across loan types

SELECT
    l.loan_type,
    AVG(lp.paid_amount) AS average_repayment
FROM loans l
JOIN loan_payments lp
    ON l.loan_id = lp.loan_id
GROUP BY l.loan_type
ORDER BY average_repayment DESC
LIMIT 1;


-- Q8. Look at payment methods used by customers
SELECT
    payment_method,
    COUNT(*) AS payment_count
FROM loan_payments
GROUP BY payment_method
ORDER BY payment_count DESC
LIMIT 1;
-- Sprint 4.5 — Understand Card Usage and Product

-- Q1.Question: Which card type has the highest number of cards?
SELECT
    card_type,
    COUNT(*) AS card_count
FROM cards
GROUP BY card_type
ORDER BY card_count DESC
LIMIT 1;

-- Q2.2. Examine credit limits and outstanding balances
SELECT
    card_id,
    outstanding_balance
FROM cards
ORDER BY outstanding_balance DESC
LIMIT 1;

-- Q3. Question: How many cards are active and how many are inactive?
SELECT
    is_active,
    COUNT(*) AS card_count
FROM cards
GROUP BY is_active;

-- Q4. Question: Which card has the highest reward points?
SELECT
    card_id,
    reward_points
FROM cards
ORDER BY reward_points DESC
LIMIT 1;


-- Q5.Question: Which card network has the highest number of cards?
SELECT
    network,
    COUNT(*) AS card_count
FROM cards
GROUP BY network
ORDER BY card_count DESC
LIMIT 1;

-- Q6 .Question: Which customers use the highest number of different banking products?
SELECT
    c.customer_id,
    COUNT(DISTINCT a.account_id) AS account_count,
    COUNT(DISTINCT ca.card_id) AS card_count,
    COUNT(DISTINCT l.loan_id) AS loan_count
FROM customers c
LEFT JOIN accounts a
    ON c.customer_id = a.customer_id
LEFT JOIN cards ca
    ON a.account_id = ca.account_id
LEFT JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id
ORDER BY
    (account_count + card_count + loan_count) DESC
LIMIT 1;


-- Q7.Question: How many customers have both a card and a loan linked to their banking relationship?

SELECT
    COUNT(DISTINCT a.customer_id) AS customers_with_card_and_loan
FROM accounts a
JOIN cards ca
    ON a.account_id = ca.account_id
JOIN loans l
    ON a.customer_id = l.customer_id;








