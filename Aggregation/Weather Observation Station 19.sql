-- HackerRank accepted submission
-- Dialect: MySQL
-- Selected from export entry order: 301
-- Score: 1.0

select truncate( sqrt( pow( min(lat_n)-max(lat_n),2) + pow( min(long_w)-max(long_w),2 ) ),4) 
from station;
