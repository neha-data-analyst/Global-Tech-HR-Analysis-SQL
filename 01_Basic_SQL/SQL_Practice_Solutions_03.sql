Q11: Employees whose salary is between 10000 and 20000
SELECT employee_id, salary
FROM `modular-source-494010-m2.Global_Tech.employees`
WHERE salary BETWEEN 10000 AND 20000;


Q12: Employees whose salary is not between 10000 and 20000
SELECT employee_id, salary
FROM `modular-source-494010-m2.Global_Tech.employees`
WHERE salary NOT BETWEEN 10000 AND 20000;


Q13: Employees whose salary is either 5000, 10000 or 15000
SELECT employee_id, salary
FROM `modular-source-494010-m2.Global_Tech.employees`
WHERE salary IN (5000, 10000, 15000);


Q14: Employees whose salary is not equal to 10000
SELECT employee_id, salary
FROM `modular-source-494010-m2.Global_Tech.employees`
WHERE salary != 10000;


Q15: Employees whose first name starts with A
SELECT employee_id, salary, first_name
FROM `modular-source-494010-m2.Global_Tech.employees`
WHERE first_name LIKE 'A%';
