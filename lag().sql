select
first_name,
salary,
lag(salary) over (order by salary) as previous_salary
from employees;