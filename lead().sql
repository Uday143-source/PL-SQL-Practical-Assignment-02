select
first_name,
salary,
lead(salary) over (order by salary desc) as next_salary
from employees;