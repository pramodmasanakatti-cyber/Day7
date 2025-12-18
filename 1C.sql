-- 1C Create a self-join to find transfer pairs (sender and receiver wallets)

SELECT Distinct t1.*
FROM Transactions t1
INNER JOIN Transactions t2 ON t1.Receiver_wallet_id=t2.Sender_wallet_id AND t1.Sender_wallet_id=t2.Receiver_Wallet_id;
