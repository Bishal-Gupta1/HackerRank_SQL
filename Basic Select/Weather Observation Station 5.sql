-- HackerRank accepted submission
-- Dialect: MySQL
-- Selected from export entry order: 256
-- Score: 1.0

select city, length(city) from station
order by length(city),city asc
limit 1;
select city, length(city) from station
order by length(city) desc
limit 1;
