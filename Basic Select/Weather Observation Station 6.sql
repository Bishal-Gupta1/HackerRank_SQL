-- HackerRank accepted submission
-- Dialect: Oracle
-- Selected from export entry order: 260
-- Score: 1.0

SELECT distinct CITY FROM STATION 
 where REGEXP_LIKE (CITY,'^[aeiouAEIOU].*');
