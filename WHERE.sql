-- WHERE clause

SELECT *
FROM parks_and_recreation.employee_salary
WHERE salary >= 50000;

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE birth_date > '1985-01-01'
OR NOT gender = 'male';

SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE (first_name = 'leslie' AND age = 44)
OR age > 55;


SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE first_name LIKE 'Jer%';


