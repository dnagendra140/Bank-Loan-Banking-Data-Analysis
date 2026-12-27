-- Per day --

SELECT
    transaction_date,
    COUNT(*) AS total_transactions
FROM debit_credit
GROUP BY transaction_date
ORDER BY transaction_date;

-- Per week --
SELECT
    YEARWEEK(transaction_date, 3) AS transaction_week,
    COUNT(*) AS total_transactions
FROM debit_credit
GROUP BY YEARWEEK(transaction_date, 3)
ORDER BY transaction_week;

-- Per month -- 
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
    COUNT(*) AS total_transactions
FROM debit_credit
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY transaction_month;