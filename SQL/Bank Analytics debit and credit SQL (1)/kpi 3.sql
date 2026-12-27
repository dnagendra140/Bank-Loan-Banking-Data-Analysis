SELECT
    ROUND(
        SUM(CASE WHEN transaction_type = 'Credit'
                 THEN amount ELSE 0 END)
        /
        NULLIF(SUM(CASE WHEN transaction_type = 'Debit'
                        THEN amount ELSE 0 END), 0),
        2
    ) AS credit_to_debit_ratio
FROM debit_credit;