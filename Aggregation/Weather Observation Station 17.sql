-- HackerRank accepted submission
-- Dialect: MySQL
-- Selected from export entry order: 299
-- Score: 1.0

select round(long_w,4) from station
 where lat_N>38.7780
 order by lat_N 
 limit 1;
