-- HackerRank accepted submission
-- Dialect: MySQL
-- Selected from export entry order: 303
-- Score: 1.0

select sum(city.population) from city, country
where city.countrycode=country.code and country.continent='Asia';
