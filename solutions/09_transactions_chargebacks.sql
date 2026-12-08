-- Question 9: Find for each month and country the number of approved transactions and their total amount, the number of chargebacks, and their total amount. Ignore rows where all four values are zero.

DROP TABLE IF EXISTS Chargebacks;
DROP TABLE IF EXISTS Transactions;

CREATE TABLE Transactions (
    id INT PRIMARY KEY,
    country VARCHAR(10),
    state VARCHAR(20),
    amount INT,
    trans_date DATE
);

CREATE TABLE Chargebacks (
    trans_id INT,
    trans_date DATE
);

INSERT INTO Transactions
    (id, country, state, amount, trans_date)
VALUES
(101, 'US', 'approved', 1000, '2019-05-18'),
(102, 'US', 'declined', 2000, '2019-05-19'),
(103, 'US', 'approved', 3000, '2019-06-10'),
(104, 'US', 'declined', 4000, '2019-06-13'),
(105, 'US', 'approved', 5000, '2019-06-15');

INSERT INTO Chargebacks (trans_id, trans_date)
VALUES
(102, '2019-05-29'),
(101, '2019-06-30'),
(105, '2019-09-18');

WITH CombinedData AS (
    -- Approved transaction records
    SELECT
        DATE_TRUNC('month', trans_date)::DATE AS month,
        country,
        1 AS approved_count,
        amount AS approved_amount,
        0 AS chargeback_count,
        0 AS chargeback_amount
    FROM Transactions
    WHERE state = 'approved'

    UNION ALL

    SELECT
        DATE_TRUNC('month', c.trans_date)::DATE AS month,
        t.country,
        0 AS approved_count,
        0 AS approved_amount,
        1 AS chargeback_count,
        t.amount AS chargeback_amount
    FROM Chargebacks c
    JOIN Transactions t
        ON c.trans_id = t.id
)
SELECT
    TO_CHAR(month, 'YYYY-MM') AS month,
    country,
    SUM(approved_count) AS approved_count,
    SUM(approved_amount) AS approved_amount,
    SUM(chargeback_count) AS chargeback_count,
    SUM(chargeback_amount) AS chargeback_amount
FROM CombinedData
GROUP BY month, country
HAVING
    SUM(approved_count) <> 0
    OR SUM(approved_amount) <> 0
    OR SUM(chargeback_count) <> 0
    OR SUM(chargeback_amount) <> 0
ORDER BY month, country;
