-- HackerRank accepted submission
-- Dialect: MySQL
-- Selected from export entry order: 577
-- Score: 1.0

/*
Enter your query here.
*/
select distinct(city) from station
where lower(substr(city,LENGTH(city))) in ('a','e','i','o','u');
