 Q31. Write a query to calculate the number of days each employee spent in their previous job.
   Display employee_id, job_title, start_date, end_date and job_duration_days.

 Q32. Write a query to find employees who had a previous job record. 
   Display employee_id, employee_name, previous_job_id, current_job_id and current_salary.

Q33. Write a query to find employees who had a gap of more than 30 days between consecutive job-history records
   Display employee_id, employee_name, previous_job_end_date, current_job_start_date and gap_in_days.

Q34. Write a query to find employees who have never changed their jobs.
   Display employee_id, first_name, job_id, salary and department_id. Use NOT EXISTS.

Q35. Write a query to divide employees into 4 salary groups within each department using NTILE(). 
   Display employee_id, first_name, department_id, salary and salary_quartile.
