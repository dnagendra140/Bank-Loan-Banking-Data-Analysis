CREATE DATABASE IF NOT EXISTS banking_data;
USE banking_data;

CREATE TABLE debit_credit (
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    account_number VARCHAR(50),
    transaction_date DATE,
    transaction_type VARCHAR(20),
    amount DECIMAL(15,2),
    balance DECIMAL(15,2),
    description TEXT,
    branch VARCHAR(100),
    transaction_method VARCHAR(50),
    currency VARCHAR(10),
    bank_name VARCHAR(100)
);






LOAD DATA LOCAL INFILE
'C:/Debit and Credit banking_data.csv'
INTO TABLE debit_credit
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    customer_id,
    customer_name,
    account_number,
    @transaction_date,
    transaction_type,
    amount,
    balance,
    description,
    branch,
    transaction_method,
    currency,
    bank_name
)
SET transaction_date =
    STR_TO_DATE(TRIM(@transaction_date), '%d-%m-%Y');
    
    
    
    
    
    
    
    
    
    
    USE banking_data;

SELECT COUNT(*) AS total_rows
FROM debit_credit;

SELECT *
FROM debit_credit
LIMIT 10;