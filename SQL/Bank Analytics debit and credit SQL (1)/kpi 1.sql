SELECT SUM(amount) AS total_credit_amount
FROM debit_credit
WHERE transaction_type = 'Credit';