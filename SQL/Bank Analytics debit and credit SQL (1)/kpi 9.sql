SELECT
    transaction_method,
    COUNT(*) AS transaction_count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM debit_credit),
        2
    ) AS transaction_percentage
FROM debit_credit
GROUP BY transaction_method
ORDER BY transaction_count DESC;