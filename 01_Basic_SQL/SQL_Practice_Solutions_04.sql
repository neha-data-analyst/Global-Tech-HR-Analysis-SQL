Q16: Employees whose salary is greater than 10000
  and department_id is 60

SELECT employee_id, first_name, salary, department_id
FROM `modular-source-494010-m2.Global_Tech.employees`
WHERE salary > 10000 AND department_id = 60;


Q17: Employees belonging to department 60 or 90

SELECT employee_id, first_name, salary, department_id
FROM `modular-source-494010-m2.Global_Tech.employees`
WHERE department_id IN (60, 90);


Q18: Employees whose salary is greater than 10000
  and department_id is either 60 or 90

SELECT employee_id, first_name, salary, department_id
FROM `modular-source-494010-m2.Global_Tech.employees`
WHERE salary > 10000 AND department_id IN (60, 90);


Q19: Employees who do not belong to department 60 or 90

SELECT employee_id, first_name, salary, department_id
FROM `modular-source-494010-m2.Global_Tech.employees`
WHERE department_id NOT IN (60, 90);


Q20: Employees whose first name starts with S
  and salary is greater than 10000

SELECT employee_id, first_name, salary, department_id
FROM `modular-source-494010-m2.Global_Tech.employees`
WHERE first_name LIKE 'S%' AND salary > 10000;
