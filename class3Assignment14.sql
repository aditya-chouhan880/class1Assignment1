CREATE TABLE deposits (
    id SERIAL PRIMARY KEY,
    account_no INT,
    amount NUMERIC(10,2),
    txn_date DATE
);

CREATE TABLE withdrawals (
    id SERIAL PRIMARY KEY,
    account_no INT,
    amount NUMERIC(10,2),
    txn_date DATE
);

INSERT INTO deposits (account_no, amount, txn_date) VALUES
(1001, 10000, '2026-01-01'),
(1001, 5000, '2026-01-03'),
(1001, 7000, '2026-01-05'),
(1002, 8000, '2026-01-02'),
(1002, 3000, '2026-01-04'),
(1002, 6000, '2026-01-06'),
(1003, 9000, '2026-01-01'),
(1003, 4000, '2026-01-07');

INSERT INTO withdrawals (account_no, amount, txn_date) VALUES
(1001, 2000, '2026-01-02'),
(1001, 5000, '2026-01-03'),
(1001, 3000, '2026-01-06'),
(1002, 4000, '2026-01-03'),
(1002, 6000, '2026-01-06'),
(1002, 2000, '2026-01-08'),
(1003, 5000, '2026-01-04'),
(1003, 7000, '2026-01-08');

SELECT txn_date, amount, 'Deposit' AS type
FROM deposits
WHERE account_no = 1001

UNION ALL

SELECT txn_date, amount, 'Withdrawal' AS type
FROM withdrawals
WHERE account_no = 1001
ORDER BY txn_date;

SELECT account_no
FROM deposits

UNION

SELECT account_no
FROM withdrawals
ORDER BY account_no;

SELECT txn_date, amount
FROM deposits
WHERE account_no = 1001

UNION

SELECT txn_date, amount
FROM withdrawals
WHERE account_no = 1001
ORDER BY txn_date;

SELECT txn_date, amount
FROM deposits
WHERE account_no = 1001

UNION ALL

SELECT txn_date, amount
FROM withdrawals
WHERE account_no = 1001
ORDER BY txn_date;

SELECT account_no, amount, txn_date, 'Deposit' AS type
FROM deposits
WHERE amount > 5000

UNION ALL

SELECT account_no, amount, txn_date, 'Withdrawal' AS type
FROM withdrawals
WHERE amount > 5000
ORDER BY amount DESC;

SELECT account_no, COUNT(*) AS total_transactions
FROM (
    SELECT account_no FROM deposits

    UNION ALL

    SELECT account_no FROM withdrawals
) AS all_transactions
GROUP BY account_no
ORDER BY account_no;

SELECT account_no, amount
FROM deposits

UNION

SELECT account_no, txn_date
FROM withdrawals;

SELECT account_no, amount
FROM deposits

UNION

SELECT account_no, amount
FROM withdrawals;