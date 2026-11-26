select
first_name,
department_id,
salary,
avg(salary) over (partition by department_id) as dept_avg_salary,
sum(salary) over (partition by department_id) as salary_difference
from employees;
