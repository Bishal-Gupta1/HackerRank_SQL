-- HackerRank accepted submission
-- Dialect: MySQL
-- Selected from export entry order: 293
-- Score: 1.0

SELECT salary * months AS earnings, COUNT(*)
FROM Employee
GROUP BY earnings
ORDER BY earnings DESC
LIMIT 1;
