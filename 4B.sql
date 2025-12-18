-- 4B User activity ranking
WITH UserActivity AS (
SELECT u.User_id AS User_id,u.Full_name AS Full_name,COUNT(t.Transaction_id) AS Transaction_count,SUM(t.Amount) AS Total_amount
FROM Users u
INNER JOIN Wallets w ON w.User_id=u.User_id
INNER JOIN Transactions t ON t.Sender_wallet_id=w.Wallet_id
WHERE t.Statuss='SUCCESS'
GROUP BY User_id,Full_name)

SELECT User_id,FUll_name,Transaction_count,Total_amount, RANK() OVER (ORDER BY Transaction_count DESC) AS Activity_rank
FROM UserActivity;