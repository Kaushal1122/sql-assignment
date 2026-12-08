-- Question 2: Find the Nth highest salary

DROP TABLE IF EXISTS Employee;

CREATE TABLE Employee (
    id INT PRIMARY KEY,
    salary INT
);

INSERT INTO Employee (id, salary)
VALUES
(1, 100),
(2, 200),
(3, 300);

DROP FUNCTION IF EXISTS getNthHighestSalary(INTEGER);

CREATE FUNCTION getNthHighestSalary(p_n INTEGER)
RETURNS INTEGER
LANGUAGE SQL
AS $$
    SELECT salary
    FROM (
        SELECT DISTINCT salary
        FROM Employee
        WHERE p_n > 0
        ORDER BY salary DESC
        OFFSET (p_n - 1)
        LIMIT 1
    ) AS ranked_salary;
$$;

SELECT getNthHighestSalary(2);

-- POSTGRESQL's psql displays NULL values as empty spaces
SELECT getNthHighestSalary(4);
