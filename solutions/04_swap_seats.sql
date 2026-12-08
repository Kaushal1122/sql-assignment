-- Question 4: Swap the seat IDs of consecutive students

DROP TABLE IF EXISTS Seat;

CREATE TABLE Seat (
    id INT PRIMARY KEY,
    student VARCHAR(50)
);

INSERT INTO Seat (id, student)
VALUES
(1, 'Abbot'),
(2, 'Doris'),
(3, 'Emerson'),
(4, 'Green'),
(5, 'Jeames');

SELECT
    CASE
        WHEN MOD(id, 2) = 1
             AND EXISTS (
                 SELECT 1
                 FROM Seat s2
                 WHERE s2.id = Seat.id + 1
             )
        THEN id + 1
        WHEN MOD(id, 2) = 0
        THEN id - 1
        ELSE id
    END AS id,
    student
FROM Seat
ORDER BY id;
