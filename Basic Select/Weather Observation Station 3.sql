-- HackerRank accepted submission
-- Dialect: Oracle
-- Selected from export entry order: 575
-- Score: 1.0

select distinct(city) from station
where mod(id,2)=0;
