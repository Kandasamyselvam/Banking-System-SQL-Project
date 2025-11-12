-- 🏦 BANKING SYSTEM DATABASE PROJECT
-- Full SQL Script

-- 1️⃣ Create Database
CREATE DATABASE BankingSystem;
USE BankingSystem;

-- 2️⃣ Create Tables
CREATE TABLE Branch (
    branch_id INT PRIMARY KEY AUTO_INCREMENT,
    branch_name VARCHAR(100),
    branch_city VARCHAR(100)
);

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    address VARCHAR(200),
    phone VARCHAR(15),
    branch_id INT,
    FOREIGN KEY (branch_id) REFERENCES Branch(branch_id)
);

CREATE TABLE Account (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    account_type VARCHAR(20),
    balance DECIMAL(12,2),
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Transaction (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    trans_type VARCHAR(10),  -- Deposit or Withdraw
    amount DECIMAL(12,2),
    trans_date DATE,
    FOREIGN KEY (account_id) REFERENCES Account(account_id)
);

-- 3️⃣ Insert Sample Data

INSERT INTO Branch (branch_name, branch_city) VALUES 
('Main Branch', 'Chennai'),
('Town Branch', 'Madurai'),
('City Branch', 'Coimbatore');

INSERT INTO Customer (customer_name, address, phone, branch_id) VALUES
('Ravi Kumar', 'Chennai', '9876543210', 1),
('Priya Singh', 'Madurai', '8765432109', 2),
('Arun Raj', 'Coimbatore', '7654321098', 3),
('Divya Sharma', 'Chennai', '9998887776', 1);

INSERT INTO Account (account_type, balance, customer_id) VALUES
('Savings', 25000.00, 1),
('Current', 80000.00, 2),
('Savings', 45000.00, 3),
('Savings', 120000.00, 4);

INSERT INTO Transaction (account_id, trans_type, amount, trans_date) VALUES
(1, 'Deposit', 5000.00, '2025-11-01'),
(1, 'Withdraw', 2000.00, '2025-11-02'),
(2, 'Deposit', 15000.00, '2025-11-02'),
(3, 'Deposit', 10000.00, '2025-11-03'),
(4, 'Withdraw', 50000.00, '2025-11-04'),
(4, 'Deposit', 70000.00, '2025-11-04');

-- 4️⃣ Useful Queries

-- 1. Show all customers with account details
SELECT c.customer_name, a.account_type, a.balance, b.branch_name
FROM Customer c
JOIN Account a ON c.customer_id = a.customer_id
JOIN Branch b ON c.branch_id = b.branch_id;

-- 2. High-Value Transactions (> ₹50,000)
SELECT 
    t.transaction_id, c.customer_name, t.amount, t.trans_type, t.trans_date
FROM Transaction t
JOIN Account a ON t.account_id = a.account_id
JOIN Customer c ON a.customer_id = c.customer_id
WHERE t.amount > 50000;

-- 3. Total Balance per Branch
SELECT 
    b.branch_name,
    SUM(a.balance) AS total_balance
FROM Account a
JOIN Customer c ON a.customer_id = c.customer_id
JOIN Branch b ON c.branch_id = b.branch_id
GROUP BY b.branch_name;

-- 4. Daily Deposit Summary
SELECT 
    trans_date,
    SUM(amount) AS total_daily_deposit
FROM Transaction
WHERE trans_type = 'Deposit'
GROUP BY trans_date
ORDER BY trans_date;

-- 5. Total Transactions per Customer
SELECT 
    c.customer_name,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(CASE WHEN t.trans_type='Deposit' THEN t.amount ELSE 0 END) AS total_deposit,
    SUM(CASE WHEN t.trans_type='Withdraw' THEN t.amount ELSE 0 END) AS total_withdraw
FROM Customer c
JOIN Account a ON c.customer_id = a.customer_id
JOIN Transaction t ON a.account_id = t.account_id
GROUP BY c.customer_name;

-- 6. Customers with Low Balance (< ₹10,000)
SELECT 
    c.customer_name, a.balance
FROM Account a
JOIN Customer c ON a.customer_id = c.customer_id
WHERE a.balance < 10000;

-- 7. Create a View for Branch Balances
CREATE VIEW Branch_Balance_View AS
SELECT 
    b.branch_name,
    SUM(a.balance) AS total_balance
FROM Account a
JOIN Customer c ON a.customer_id = c.customer_id
JOIN Branch b ON c.branch_id = b.branch_id
GROUP BY b.branch_name;

-- ✅ End of SQL Project Script
