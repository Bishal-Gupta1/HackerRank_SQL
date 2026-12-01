-- HackerRank accepted submission
-- Dialect: T-SQL
-- Selected from export entry order: 588
-- Score: 1.0

/*
Enter your query here.
Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
*/
  /*  SELECT  
        Name,
        Occupation,
        DENSE_RANK() OVER (PARTITION BY Occupation ORDER BY Name)[Rank]
    FROM Occupations;
*/
SELECT [Doctor],[Professor],[Singer],[Actor]
FROM(
    SELECT  
        Name,
        Occupation,
        DENSE_RANK() OVER (PARTITION BY Occupation ORDER BY Name)[Rank]
    FROM Occupations
)t1
    PIVOT(
    MAX(Name)
    FOR [Occupation] IN ([Doctor],[Professor],[Singer],[Actor])
)t;--*/
