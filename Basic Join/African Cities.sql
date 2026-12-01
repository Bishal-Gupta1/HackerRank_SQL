-- HackerRank accepted submission
-- Dialect: MySQL
-- Selected from export entry order: 304
-- Score: 1.0

select city.name from city, country
where city.countrycode=country.code and country.continent='Africa';
