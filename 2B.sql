-- 2B List transactions greater than the user's average transaction
SELECT *
FROM Transactions
WHERE Amount>(SELECT AVG(Amount) FROM Transactions);