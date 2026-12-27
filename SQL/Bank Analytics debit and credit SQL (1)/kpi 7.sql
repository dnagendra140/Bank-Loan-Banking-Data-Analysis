SELECT
    branch,
    SUM(amount) AS total_transaction_amount
FROM debit_credit
GROUP BY branch
ORDER BY total_transaction_amount DESC;