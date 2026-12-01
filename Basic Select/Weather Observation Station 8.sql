-- HackerRank accepted submission
-- Dialect: Oracle
-- Selected from export entry order: 265
-- Score: 1.0

SELECT city FROM STATION 
 where REGEXP_LIKE (city , '^[aeiouAEIOU].*[aeiouAEIOU]$');
