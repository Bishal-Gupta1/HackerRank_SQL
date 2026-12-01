-- HackerRank accepted submission
-- Dialect: T-SQL
-- Selected from export entry order: 625
-- Score: 1.0

;WITH CTE_TotalScoreOfEachHacker AS (
    SELECT 
        h.Hacker_ID,
        h.Name,
        SUM(ms.maxScore) AS [TotalScore]
    FROM Hackers h
    --Max Score from each challange of a Hacker
    JOIN( SELECT Hacker_ID, MAX(Score) AS[maxScore] 
          FROM Submissions
          GROUP BY Hacker_ID, Challenge_ID 
         )ms ON ms.Hacker_ID = h.Hacker_ID
    
    GROUP BY h.Hacker_ID, h.Name
)
SELECT *
FROM CTE_TotalScoreOfEachHacker
WHERE TotalScore <> 0
ORDER BY TotalScore DESC, Hacker_ID;
