-- HackerRank accepted submission
-- Dialect: T-SQL
-- Selected from export entry order: 628
-- Score: 1.0

SELECT
    s.Name
FROM Students s 
JOIN Packages p ON p.ID = s.ID
JOIN Friends f  ON f.ID = s.ID
OUTER APPLY( 
    SELECT Salary 
    FROM Packages 
    WHERE ID = f.Friend_ID
)BestFriends

WHERE BestFriends.Salary > p.Salary

ORDER BY BestFriends.Salary;
