-- Question 8: Find the prices of all products on 2019-08-16. Assume the initial price of every product before any change is 10.

DROP TABLE IF EXISTS Products;

CREATE TABLE Products (
    product_id INT,
    new_price INT,
    change_date DATE,
    PRIMARY KEY (product_id, change_date)
);

INSERT INTO Products (product_id, new_price, change_date)
VALUES
(1, 20, '2019-08-14'),
(2, 50, '2019-08-14'),
(1, 30, '2019-08-15'),
(1, 35, '2019-08-16'),
(2, 65, '2019-08-17'),
(3, 20, '2019-08-18');

WITH ProductList AS (
    SELECT DISTINCT product_id
    FROM Products
),
LatestChange AS (
    SELECT
        product_id,
        MAX(change_date) AS latest_change_date
    FROM Products
    WHERE change_date <= DATE '2019-08-16'
    GROUP BY product_id
)
SELECT
    p.product_id,
    COALESCE(pr.new_price, 10) AS price
FROM ProductList p
LEFT JOIN LatestChange lc
    ON p.product_id = lc.product_id
LEFT JOIN Products pr
    ON lc.product_id = pr.product_id
    AND lc.latest_change_date = pr.change_date
ORDER BY p.product_id;
