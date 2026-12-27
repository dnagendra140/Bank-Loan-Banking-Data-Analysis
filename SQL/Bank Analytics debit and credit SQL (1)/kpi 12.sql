SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
    COUNT(*) AS suspicious_transaction_count
FROM debit_credit
WHERE amount >= 4500
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY transaction_month;