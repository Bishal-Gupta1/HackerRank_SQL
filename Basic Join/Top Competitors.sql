-- HackerRank accepted submission
-- Dialect: T-SQL
-- Selected from export entry order: 623
-- Score: 1.0

;WITH CTE_TopCompetitors (Hacker_ID, Name, cnt) AS
(SELECT
    h.Hacker_ID,
    h.name,
    COUNT(1) AS [cnt]
 
 FROM Hackers h
 JOIN Submissions s ON s.Hacker_ID = h.Hacker_ID 
 JOIN Challenges c  ON c.Challenge_ID = s.Challenge_ID
 JOIN Difficulty d  ON d.Difficulty_Level = c.Difficulty_Level 
                       AND s.Score = d.Score

 GROUP BY h.Hacker_ID, h.name 
) 
SELECT Hacker_ID, Name 
FROM CTE_TopCompetitors
WHERE cnt > 1
ORDER BY cnt DESC, Hacker_ID;
