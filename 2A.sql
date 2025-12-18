-- 2A Find users with wallet balance above average
SELECT u.*,w.Balance
FROM Wallets w
INNER JOIN Users u ON u.User_id=w.User_id
WHERE w.Balance>(SELECT AVG(Balance) FROM Wallets);
