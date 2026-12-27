SELECT
    SUM(CASE WHEN transaction_type = 'Credit'
             THEN amount ELSE 0 END)
    -
    SUM(CASE WHEN transaction_type = 'Debit'
             THEN amount ELSE 0 END)
    AS net_transaction_amount
FROM debit_credit;