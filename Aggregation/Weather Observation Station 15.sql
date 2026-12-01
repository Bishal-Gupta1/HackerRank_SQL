-- HackerRank accepted submission
-- Dialect: Oracle
-- Selected from export entry order: 297
-- Score: 1.0

select round(long_w,4) from station
 where lat_n=(select max(lat_n) from station where lat_n<137.2345);
