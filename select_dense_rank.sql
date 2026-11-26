select
first_name,
salary,
dense_rank()over (order by salary desc) as salary_rank
from employees;