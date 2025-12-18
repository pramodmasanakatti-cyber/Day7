-- 1A List all users with their wallet balances (LEFT JOIN)
SELECT *
FROM Users u
LEFT JOIN Wallets w ON u.user_id=w.user_id;
