Q26: Find employees whose salary is greater than their department average.

SELECT
    e.employee_id,
    e.first_name,
    e.salary,
    e.department_id
FROM `modular-source-494010-m2.Global_Tech.employees` e
WHERE e.salary > (
    SELECT AVG(e1.salary)
    FROM `modular-source-494010-m2.Global_Tech.employees` e1
    WHERE e.department_id = e1.department_id
);


Q27: Find top 2 highest-paid employees in each department.

WITH temp AS (
    SELECT
        employee_id,
        first_name,
        salary,
        department_id,
        RANK() OVER (
            PARTITION BY department_id
            ORDER BY salary DESC
        ) AS salary_rank
    FROM `modular-source-494010-m2.Global_Tech.employees`
)
SELECT *
FROM temp
WHERE salary_rank <= 2;


Q28: Find employees who earn more than their managers.

SELECT
    e.employee_id,
    e.first_name AS employee_name,
    e.salary AS employee_salary,
    m.employee_id AS manager_id,
    m.first_name AS manager_name,
    m.salary AS manager_salary
FROM `modular-source-494010-m2.Global_Tech.employees` e
INNER JOIN `modular-source-494010-m2.Global_Tech.employees` m
    ON e.manager_id = m.employee_id
WHERE e.salary > m.salary;


Q29: Find departments having total salary expenditure greater than 50000.

SELECT
    e.department_id,
    d.department_name,
    COUNT(e.employee_id) AS total_employees,
    SUM(e.salary) AS total_salary
FROM `modular-source-494010-m2.Global_Tech.employees` e
INNER JOIN `modular-source-494010-m2.Global_Tech.departments` d
    ON e.department_id = d.department_id
GROUP BY
    e.department_id,
    d.department_name
HAVING SUM(e.salary) > 50000
ORDER BY total_salary DESC;


Q30: Display employees who changed jobs with previous and current job titles and department IDs.

SELECT
    e.employee_id,
    e.first_name,
    j1.job_title AS previous_job_title,
    j.job_title AS current_job_title,
    jh.department_id AS previous_department_id,
    e.department_id AS current_department_id
FROM `modular-source-494010-m2.Global_Tech.employees` e
INNER JOIN `modular-source-494010-m2.Global_Tech.job_history` jh
    ON e.employee_id = jh.employee_id
INNER JOIN `modular-source-494010-m2.Global_Tech.jobs` j1
    ON jh.job_id = j1.job_id
INNER JOIN `modular-source-494010-m2.Global_Tech.jobs` j
    ON e.job_id = j.job_id;
