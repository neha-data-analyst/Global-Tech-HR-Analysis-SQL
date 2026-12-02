Q6: Total salary department-wise
SELECT department_id, SUM(salary) AS total_salary
FROM `modular-source-494010-m2.Global_Tech.employees`
GROUP BY department_id;


Q7: Average salary department-wise
SELECT department_id, AVG(salary) AS average_salary
FROM `modular-source-494010-m2.Global_Tech.employees`
GROUP BY department_id;


Q8: Employees earning above average salary
SELECT employee_id, salary
FROM `modular-source-494010-m2.Global_Tech.employees`
WHERE salary > (
    SELECT AVG(salary)
    FROM `modular-source-494010-m2.Global_Tech.employees`
);


Q9: Employees with NULL commission percentage
SELECT employee_id, commission_pct
FROM `modular-source-494010-m2.Global_Tech.employees`
WHERE commission_pct IS NULL;


Q10: Employees hired after 1 January 2005
SELECT employee_id, hire_date
FROM `modular-source-494010-m2.Global_Tech.employees`
WHERE hire_date > '2005-01-01';

Note: No rows returned because the latest hire date is 2000-04-21.
