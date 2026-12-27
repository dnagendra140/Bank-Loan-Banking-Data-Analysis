SELECT
    customer_id,
    account_number,
    transaction_date,
    transaction_type,
    amount,
    branch,
    CASE
        WHEN amount >= 4500 THEN 'High Risk'
        ELSE 'Normal'
    END AS risk_flag
FROM debit_credit
ORDER BY amount DESC;

-- summarize flagged transactions --
SELECT
    CASE
        WHEN amount >= 4500 THEN 'High Risk'
        ELSE 'Normal'
    END AS risk_flag,
    COUNT(*) AS transaction_count,
    SUM(amount) AS total_amount
FROM debit_credit
GROUP BY risk_flag;