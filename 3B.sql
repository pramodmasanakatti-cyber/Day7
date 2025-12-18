-- 3B Daily transaction summary with running totals
SELECT Transaction_date,Daily_total,SUM(Daily_total) OVER (ORDER BY Transaction_date) AS Running_total
FROM (
SELECT DATE(Transaction_date) AS Transaction_date,SUM(Amount) AS Daily_total
FROM Transactions
WHERE Statuss='SUCCESS'
GROUP BY Transaction_date) Daily_summary
ORDER BY Transaction_date;