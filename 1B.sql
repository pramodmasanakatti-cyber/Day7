-- 1B Find transactions between two specific wallets (INNER JOIN with multiple tables)
SELECT t.Transaction_id,
	   sender.Full_name AS Full_name,
       receiver.Full_name AS Full_name,
       t.Amount,
       t.Statuss,
       t.Transaction_date
FROM Transactions t
INNER JOIN Wallets sw ON sw.Wallet_id=t.Sender_wallet_id
INNER JOIN Wallets rw ON rw.Wallet_id=t.Receiver_wallet_id
INNER JOIN Users sender ON sender.User_id=sw.User_id
INNER JOIN Users receiver ON receiver.User_id=rw.User_id
WHERE t.Sender_wallet_id=1 AND t.Receiver_wallet_id=2;
