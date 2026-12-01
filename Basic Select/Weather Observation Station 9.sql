-- HackerRank accepted submission
-- Dialect: MySQL
-- Selected from export entry order: 267
-- Score: 1.0

SELECT distinct city FROM STATION 
 where city regexp '^[^aeiou].*';
