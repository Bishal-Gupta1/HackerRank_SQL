-- HackerRank accepted submission
-- Dialect: MySQL
-- Selected from export entry order: 271
-- Score: 1.0

select name from students
where marks>75
order by RIGHT(name,3) , id;
