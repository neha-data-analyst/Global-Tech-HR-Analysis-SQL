
Q21: Find departments having more than 5 employees.

SELECT
    department_id,
    COUNT(*) AS total_employees
FROM `modular-source-494010-m2.Global_Tech.employees`
GROUP BY department_id
HAVING COUNT(*) > 5;


Q22: Find minimum and maximum salary in each department.

SELECT
    department_id,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM `modular-source-494010-m2.Global_Tech.employees`
GROUP BY department_id;


Q23: Find departments whose average salary is greater than 10000.
  Round average salary to 2 decimal places and sort descending.

SELECT
    department_id,
    ROUND(AVG(salary), 2) AS avg_salary
FROM `modular-source-494010-m2.Global_Tech.employees`
GROUP BY department_id
HAVING AVG(salary) > 10000
ORDER BY avg_salary DESC;


Q24: Categorize employees based on their salary using CASE WHEN and CTE.

WITH temp AS (
    SELECT
        employee_id,
        first_name,
        salary,
        CASE
            WHEN salary >= 15000 THEN 'High Salary'
            WHEN salary BETWEEN 10000 AND 14999 THEN 'Medium Salary'
            ELSE 'Low Salary'
        END AS salary_category
    FROM `modular-source-494010-m2.Global_Tech.employees`
)

SELECT
    employee_id,
    first_name,
    salary,
    salary_category
FROM temp;


Q25: Display employee ID, first name, salary
  and department name using INNER JOIN.

SELECT
    e.employee_id,
    e.first_name,
    e.salary,
    d.department_name
FROM `modular-source-494010-m2.Global_Tech.employees` AS e
INNER JOIN `modular-source-494010-m2.Global_Tech.departments` AS d
ON e.department_id = d.department_id;
