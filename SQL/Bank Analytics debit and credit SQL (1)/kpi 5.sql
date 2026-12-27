SELECT
    account_number,
    COUNT(*) AS transaction_count,
    ROUND(AVG(balance), 2) AS average_balance,
    ROUND(COUNT(*) / NULLIF(AVG(balance), 0), 4)
        AS account_activity_ratio
FROM debit_credit
GROUP BY account_number;