-- 3C Top 5 wallets by transaction count
SELECT w.Wallet_id,COUNT(t.Transaction_id) AS Transactions_count
FROM Wallets w
LEFT JOIN Transactions t ON t.Sender_wallet_id=w.Wallet_id OR t.Receiver_wallet_id=w.Wallet_id
GROUP BY w.Wallet_id
ORDER BY Transactions_count DESC
LIMIT 5;
 