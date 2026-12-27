SELECT
    bank_name,
    SUM(amount) AS total_transaction_amount,
    COUNT(*) AS transaction_count
FROM debit_credit
GROUP BY bank_name
ORDER BY total_transaction_amount DESC;