Q36: Display the yearly hiring trend and calculate cumulative hires over the years.

WITH yearly_hiring AS (
    SELECT
        EXTRACT(YEAR FROM hire_date) AS hiring_year,
        COUNT(*) AS hired_employee
    FROM `modular-source-494010-m2.Global_Tech.employees`
    GROUP BY hiring_year
)
SELECT
    hiring_year,
    hired_employee,
    SUM(hired_employee) OVER(
        ORDER BY hiring_year
    ) AS cumulative_hires
FROM yearly_hiring
ORDER BY hiring_year;


Q37: Display department-wise total employees, number of employees earning salary >= 15000, and
  number of employees earning salary < 15000.

SELECT
    department_id,
    COUNT(*) AS total_employees,
    COUNTIF(salary >= 15000) AS high_salary_employees,
    COUNTIF(salary < 15000) AS low_salary_employees
FROM `modular-source-494010-m2.Global_Tech.employees`
GROUP BY department_id
ORDER BY department_id;


Q38: Display employee_id, employee_name and manager_name. If an employee does not have a manager, 
  display 'No Manager' instead of NULL.

SELECT
    e.employee_id,
    e.first_name AS employee_name,
    COALESCE(m.first_name, 'No Manager') AS manager_name
FROM `modular-source-494010-m2.Global_Tech.employees` e
LEFT JOIN `modular-source-494010-m2.Global_Tech.employees` m
    ON e.manager_id = m.employee_id;


Q39: Display each department_id along with all employee names belonging to that department in a single row, 
  separated by commas.

SELECT
    department_id,
    STRING_AGG(first_name, ', ') AS employee_name
FROM `modular-source-494010-m2.Global_Tech.employees`
GROUP BY department_id;


Q40: Calculate each department's total salary and its percentage contribution to the overall company salary.

WITH dept_sal AS (
    SELECT
        department_id,
        SUM(salary) AS department_total_salary
    FROM `modular-source-494010-m2.Global_Tech.employees`
    GROUP BY department_id
),
company_sal AS (
    SELECT
        SUM(salary) AS company_total_salary
    FROM `modular-source-494010-m2.Global_Tech.employees`
)
SELECT
    d.department_id,
    d.department_total_salary,
    c.company_total_salary,
    SAFE_DIVIDE(
        d.department_total_salary,
        c.company_total_salary
    ) * 100 AS department_salary_percentage
FROM dept_sal d
CROSS JOIN company_sal c
ORDER BY department_id ASC;
