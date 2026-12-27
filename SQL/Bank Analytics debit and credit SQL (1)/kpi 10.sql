WITH monthly_branch AS (
    SELECT
        branch,
        DATE_FORMAT(transaction_date, '%Y-%m') AS month,
        SUM(amount) AS monthly_amount
    FROM debit_credit
    GROUP BY branch,
             DATE_FORMAT(transaction_date, '%Y-%m')
),
growth AS (
    SELECT
        branch,
        month,
        monthly_amount,
        LAG(monthly_amount) OVER (
            PARTITION BY branch ORDER BY month
        ) AS previous_month_amount
    FROM monthly_branch
)
SELECT
    branch,
    month,
    monthly_amount,
    previous_month_amount,
    ROUND(
        (monthly_amount - previous_month_amount)
        * 100.0 / NULLIF(previous_month_amount, 0),
        2
    ) AS growth_percentage
FROM growth
ORDER BY branch, month;