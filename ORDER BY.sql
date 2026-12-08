-- GROUP BY

SELECT *
FROM parks_and_recreation.employee_demographics;


SELECT gender
FROM parks_and_recreation.employee_demographics
GROUP BY gender;


SELECT gender, COUNT(gender)
FROM parks_and_recreation.employee_demographics
GROUP BY gender;


SELECT *
FROM parks_and_recreation.employee_demographics
ORDER BY gender, age DESC;