-- HackerRank accepted submission
-- Dialect: MySQL
-- Selected from export entry order: 300
-- Score: 1.0

-- select min(lat_n) as a, max(lat_n) as c, min(long_w) as b, max(long_w) as d,
-- round((abs(a-c) + abs(b-d)),4)            
-- from station;

select round(abs(min(lat_n)-max(lat_n)) + abs(min(long_w)-max(long_w)),4) from station;
