-- 2C Find wallets with no transactions (using NOT EXISTS)

SELECT *
FROM Wallets w
WHERE NOT EXISTS (SELECT 1 FROM Transactions WHERE w.Wallet_id=Sender_wallet_id OR w.Wallet_id=Receiver_wallet_id);
