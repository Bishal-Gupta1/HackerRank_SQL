-- HackerRank accepted submission
-- Dialect: MySQL
-- Selected from export entry order: 269
-- Score: 1.0

select distinct city from station
where city regexp  '^[^aeiou].*|.*[^aeiou]$';
