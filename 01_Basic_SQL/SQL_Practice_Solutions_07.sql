Q31: Calculate the number of days each employee spent in their previous job. Display employee_id, job_title, start_date, end_date and job_duration_days.

SELECT
jh.employee_id,
j.job_title,
jh.start_date,
jh.end_date,
DATE_DIFF(jh.end_date, jh.start_date, DAY) AS job_duration_days
FROM modular-source-494010-m2.Global_Tech.job_history jh
INNER JOIN modular-source-494010-m2.Global_Tech.jobs j
ON jh.job_id = j.job_id
ORDER BY jh.employee_id, job_duration_days DESC;

Q32: Find employees who had a previous job record. Display employee_id, employee_name, previous_job_id, current_job_id and current_salary.

WITH temp AS (
SELECT
employee_id,
job_id,
start_date,
LAG(job_id) OVER(
PARTITION BY employee_id
ORDER BY start_date
) AS previous_job_id
FROM modular-source-494010-m2.Global_Tech.job_history
)
SELECT
t.employee_id,
e.first_name AS employee_name,
t.previous_job_id,
e.job_id AS current_job_id,
e.salary AS current_salary
FROM temp t
INNER JOIN modular-source-494010-m2.Global_Tech.employees e
ON t.employee_id = e.employee_id
WHERE t.previous_job_id IS NOT NULL;

Q33: Find employees who had a gap of more than 30 days between consecutive job-history records. Display employee_id, employee_name, previous_job_end_date, current_job_start_date and gap_in_days.

WITH temp AS (
SELECT
jh.employee_id,
jh.start_date,
jh.end_date,
LAG(jh.end_date) OVER(
PARTITION BY jh.employee_id
ORDER BY jh.start_date
) AS previous_end_date
FROM modular-source-494010-m2.Global_Tech.job_history jh
)
SELECT
t.employee_id,
e.first_name AS employee_name,
t.previous_end_date AS previous_job_end_date,
t.start_date AS current_job_start_date,
DATE_DIFF(t.start_date, t.previous_end_date, DAY) AS gap_in_days
FROM temp t
INNER JOIN modular-source-494010-m2.Global_Tech.employees e
ON t.employee_id = e.employee_id
WHERE t.previous_end_date IS NOT NULL
AND DATE_DIFF(t.start_date, t.previous_end_date, DAY) > 30
ORDER BY gap_in_days DESC;

Q34: Find employees who have never changed their jobs. Display employee_id, first_name, job_id, salary and department_id.

SELECT
e.employee_id,
e.first_name,
e.job_id,
e.salary,
e.department_id
FROM modular-source-494010-m2.Global_Tech.employees e
WHERE NOT EXISTS (
SELECT 1
FROM modular-source-494010-m2.Global_Tech.job_history jh
WHERE jh.employee_id = e.employee_id
);

Q35: Divide employees into 4 salary groups within each department. Display employee_id, first_name, department_id, salary and salary_quartile.

SELECT
employee_id,
first_name,
department_id,
salary,
NTILE(4) OVER(
PARTITION BY department_id
ORDER BY salary DESC
) AS salary_quartile
FROM modular-source-494010-m2.Global_Tech.employees;
