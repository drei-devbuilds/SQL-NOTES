SELECT *
FROM parks_and_recreation.employee_demographics
;


-- INNER JOIN
SELECT *
FROM parks_and_recreation.employee_salary;

SELECT demographics.employee_id, demographics.age, demographics.gender, salary.occupation
FROM parks_and_recreation.employee_demographics AS demographics
INNER JOIN parks_and_recreation.employee_salary AS salary
	ON demographics.employee_id = salary.employee_id
WHERE occupation LIKE '%manager%'
;

-- OUTER JOIN

SELECT * 
FROM parks_and_recreation.employee_demographics AS demographics
RIGHT JOIN parks_and_recreation.employee_salary AS salary
	ON demographics.employee_id = salary.employee_id
;

-- SELF JOIN
-- let's say you want to asign people from the list that are 1 id higher than them as their santa

SELECT 
table1.employee_id AS  ID, 
table1.first_name AS FIRSTNAME, 
table1.last_name LASTNAME, 
table2.employee_id AS SecretSanta_id, 
table2.first_name AS SecretSanta_Fname, 
table2.last_name AS SecretSanta_Lname
FROM parks_and_recreation.employee_salary AS table1
JOIN parks_and_recreation.employee_salary AS table2
	ON table1.employee_id + 1 = table2.employee_id
;



SELECT *
FROM parks_and_recreation.employee_demographics AS emp_dem
INNER JOIN parks_and_recreation.employee_salary AS emp_sal
	ON emp_dem.employee_id = emp_sal.employee_id
INNER JOIN parks_and_recreation.parks_departments AS comp_dept
	ON emp_sal.dept_id = comp_dept.department_id
;


SELECT emp_dem.employee_id, emp_dem.first_name, emp_dem.last_name , emp_sal.dept_id,
comp_dept.department_name
FROM parks_and_recreation.employee_demographics AS emp_dem
INNER JOIN parks_and_recreation.employee_salary AS emp_sal
	ON emp_dem.employee_id = emp_sal.employee_id
INNER JOIN parks_and_recreation.parks_departments AS comp_dept
	ON emp_sal.dept_id = comp_dept.department_id
;

