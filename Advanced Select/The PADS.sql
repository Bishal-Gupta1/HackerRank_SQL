-- HackerRank accepted submission
-- Dialect: MySQL
-- Selected from export entry order: 578
-- Score: 1.0

/*
Enter your query here.
*/
select 
case
    when occupation = "Doctor" then concat(name,'(D)')
    when occupation = "Actor" then  concat(name,'(A)')
    when occupation = "Singer" then concat(name,'(S)')
    else concat(name,'(P)')
end
from occupations
order by name;
select concat('There are a total of ', count(name),' ', lower(occupation),'s.') from occupations
group by occupation
order by count(name), occupation;
