-- HackerRank accepted submission
-- Dialect: T-SQL
-- Selected from export entry order: 636
-- Score: 1.0

SELECT * 
FROM( SELECT
        cn.Contest_ID,
        cn.Hacker_ID,
        cn.Name,
        SUM(ISNULL(s.ts, 0))  AS [TotalSubmissions],
        SUM(ISNULL(s.tas, 0)) AS [TotalAcceptedSubmissions],
        SUM(ISNULL(v.tv, 0))  AS [TotalViews],
        SUM(ISNULL(v.tuv, 0)) AS [TotalUniqueViews]
    
    FROM Contests cn
    JOIN Colleges cl   ON cl.Contest_ID = cn.Contest_ID
    JOIN Challenges ch ON ch.College_ID = cl.College_ID
    OUTER APPLY( SELECT 
                    SUM(Total_Views)        AS [tv],
                    SUM(Total_Unique_Views) AS [tuv]
                 FROM View_Stats 
                 WHERE Challenge_ID = ch.Challenge_ID
                 GROUP BY Challenge_ID
    )v 
    OUTER APPLY( SELECT 
                    SUM(Total_Submissions)          AS [ts],
                    SUM(Total_Accepted_Submissions) AS [tas]
                 FROM Submission_Stats
                 WHERE Challenge_ID = ch.Challenge_ID
                 GROUP BY Challenge_ID
    )s
     
    GROUP BY cn.Contest_ID, cn.Hacker_ID, cn.Name
)interviews
/*
   current test case doesn't include all four sum 0 scenario.
   Keeping it just for Samantha, in case she might have a bad day with 
   Zero views and Zero submissions !!
*/
WHERE interviews.TotalSubmissions <> 0
      OR interviews.TotalAcceptedSubmissions <> 0
      OR interviews.TotalViews <> 0
      OR interviews.TotalUniqueViews <> 0
    
ORDER BY interviews.Contest_ID;
