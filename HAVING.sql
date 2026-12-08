-- GROUP BY
-- GROUPS values by category
-- if you want an aggregation inside a grouped query you need to use HAVING
SELECT occupation, avg(salary) AS AverageSalary
FROM parks_and_recreation.employee_salary
WHERE occupation LIKE '%manager%'
GROUP BY occupation
HAVING avg(salary)
;

SELECT gender, AVG(age) AS male_AverageAge
FROM parks_and_recreation.employee_demographics
WHERE gender = 'male' 
GROUP BY gender
HAVING AVG(age)
;



-- ORDER BY
SELECT first_name, age
FROM parks_and_recreation.employee_demographics
WHERE age > 35
ORDER BY age DESC
-- LIMIT 1,4
;

