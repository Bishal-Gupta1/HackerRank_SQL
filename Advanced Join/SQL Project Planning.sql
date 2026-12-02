-- HackerRank accepted submission
-- Dialect: T-SQL
-- Selected from export entry order: 629
-- Score: 1.0

SELECT X, Y
FROM (SELECT 
        IIF(X < Y, X, Y) AS [X], 
        IIF(X < Y, Y, X) AS [Y]
      FROM Functions
      )f
GROUP BY X, Y  
HAVING COUNT(1) > 1
ORDER BY X;
