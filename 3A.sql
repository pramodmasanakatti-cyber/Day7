-- 3A Total transaction volume per user per month
SELECT u.User_id,u.Full_name,DATE_FORMAT(t.transaction_date,'%Y-%m') AS Transaction_month, SUM(t.Amount) AS Total_transaction_volume
FROM Transactions t
INNER JOIN Wallets w ON w.Wallet_id=t.Sender_wallet_id
INNER JOIN Users u ON u.User_id=w.User_id
WHERE t.Statuss='SUCCESS'
GROUP BY u.User_id,u.Full_name,Transaction_month
ORDER BY Transaction_month,Total_transaction_volume DESC;