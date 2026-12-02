-- HackerRank accepted submission
-- Dialect: T-SQL
-- Selected from export entry order: 593
-- Score: 1.0

/*
Enter your query here.
Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
*/

SELECT id, age, coins_needed, power
FROM(SELECT 
        W.id,
        Wp.age,
        W.coins_needed,
        W.power,
        DENSE_RANK() OVER(
            PARTITION BY W.power, Wp.age
            ORDER BY W.coins_needed
        )power_age_rank
    FROM Wands W
    JOIN Wands_Property Wp  ON W.code=Wp.code AND Wp.is_evil=0
)data 
WHERE power_age_rank=1
ORDER BY power DESC, age DESC;
