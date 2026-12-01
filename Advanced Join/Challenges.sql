-- HackerRank accepted submission
-- Dialect: T-SQL
-- Selected from export entry order: 624
-- Score: 1.0

SELECT
    h.Hacker_ID,
    h.name,
    COUNT(1) AS [Counts]   
INTO #ChallangesCreatedByEachHacker  
FROM Hackers h
JOIN Challenges c ON c.Hacker_ID = h.Hacker_ID    
GROUP BY h.Hacker_ID, h.name;


DECLARE @maxCount INT = (SELECT MAX(Counts) 
                         FROM #ChallangesCreatedByEachHacker);
                    
SELECT
    Hacker_ID,
    Name,
    Counts
FROM #ChallangesCreatedByEachHacker 
WHERE Counts NOT IN( SELECT Counts
                     FROM #ChallangesCreatedByEachHacker        
                     GROUP BY Counts
                     HAVING COUNT(Counts) > 1 
                            AND Counts < @maxCount
                   )
ORDER BY Counts DESC, Hacker_ID;
