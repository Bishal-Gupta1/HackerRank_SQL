-- HackerRank accepted submission
-- Dialect: MySQL
-- Selected from export entry order: 305
-- Score: 1.0

select country.continent, floor(avg(city.population)) from city inner join country
on city.countrycode=country.code
group by country.continent;
