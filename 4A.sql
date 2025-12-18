-- 4A Monthly transaction trend analysis
WITH MonthlyTransactions AS (
    SELECT
        DATE_FORMAT(Transaction_date, '%Y-%m') AS txn_month,
        COUNT(*) AS transaction_count,
        SUM(Amount) AS total_amount
    FROM Transactions
    WHERE Statuss = 'SUCCESS'
    GROUP BY txn_month
)
SELECT
    txn_month,
    transaction_count,
    total_amount,
    LAG(total_amount) OVER (ORDER BY txn_month) AS prev_month_amount,
    (total_amount - LAG(total_amount) OVER (ORDER BY txn_month)) AS month_over_month_change
FROM MonthlyTransactions
ORDER BY txn_month;
