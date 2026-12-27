SELECT SUM(amount) AS total_debit_amount
FROM debit_credit
WHERE transaction_type = 'Debit';